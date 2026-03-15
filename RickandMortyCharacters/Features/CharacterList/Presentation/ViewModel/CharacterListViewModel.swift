//
//  CharacterListViewModel.swift
//  RickandMortyCharacters
//
//  Created by Harold Villacob on 13/03/26.
//

import Foundation

@MainActor
@Observable
final class CharacterListViewModel: CharacterListViewModelProtocol {
    private(set) var state: CharacterListViewState = .initializing

    var searchText = ""
    var statusFilter: CharacterStatusFilter = .all

    private let getCharactersUseCase: GetCharactersUseCaseProtocol

    private var characters: [Character] = []
    private var hasMorePages = true
    private var currentPage = 1
    private var isLoading = false
    private var searchTask: Task<Void, Never>?
    private var loadTask: Task<Void, Never>?

    init(getCharactersUseCase: GetCharactersUseCaseProtocol) {
        self.getCharactersUseCase = getCharactersUseCase
    }

    func onAppear() {
        guard case .initializing = state else { return }
        loadCharacters()
    }

    func searchTextDidChange() {
        searchTask?.cancel()
        searchTask = Task {
            try? await Task.sleep(nanoseconds: 300_000_000)
            guard !Task.isCancelled else { return }
            resetAndLoad()
        }
    }

    func statusFilterDidChange() {
        resetAndLoad()
    }

    func loadMoreIfNeeded(currentItem: Character) {
        guard let lastItem = characters.last,
              lastItem.id == currentItem.id,
              hasMorePages,
              !isLoading else { return }
        currentPage += 1
        loadCharacters()
    }

    func retry() {
        resetAndLoad()
    }

    private func resetAndLoad() {
        loadTask?.cancel()
        characters = []
        currentPage = 1
        hasMorePages = true
        isLoading = false
        loadCharacters()
    }

    private func loadCharacters() {
        guard !isLoading else { return }
        isLoading = true

        if characters.isEmpty {
            state = .loading
        } else {
            state = .loaded(characters: characters, isLoadingMore: true, hasMorePages: hasMorePages)
        }

        loadTask = Task {
            do {
                let response = try await getCharactersUseCase.execute(
                    page: currentPage,
                    name: searchText.isEmpty ? nil : searchText,
                    status: statusFilter.queryValue
                )
                guard !Task.isCancelled else { return }
                characters.append(contentsOf: response.results)
                hasMorePages = response.info.next != nil

                if characters.isEmpty {
                    state = .empty
                } else {
                    state = .loaded(characters: characters, isLoadingMore: false, hasMorePages: hasMorePages)
                }
            } catch {
                guard !Task.isCancelled else { return }
                if characters.isEmpty {
                    state = .failure(error.localizedDescription)
                    hasMorePages = false
                } else {
                    currentPage -= 1
                    state = .loaded(characters: characters, isLoadingMore: false, hasMorePages: hasMorePages)
                }
            }
            isLoading = false
        }
    }
}
