//
//  CharacterListViewModel.swift
//  RickandMortyCharacters
//
//  Created by Harold Villacob on 13/03/26.
//

import Foundation

@Observable
final class CharacterListViewModel {
    private(set) var characters: [Character] = []
    private(set) var isLoading = false
    private(set) var errorMessage: String?
    private(set) var hasMorePages = true

    var searchText = ""
    var statusFilter: CharacterStatusFilter = .all

    let repository: CharacterRepositoryProtocol

    private var currentPage = 1
    private var searchTask: Task<Void, Never>?

    init(repository: CharacterRepositoryProtocol) {
        self.repository = repository
    }

    func onAppear() {
        guard characters.isEmpty else { return }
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
        characters = []
        currentPage = 1
        hasMorePages = true
        errorMessage = nil
        loadCharacters()
    }

    private func loadCharacters() {
        guard !isLoading else { return }
        isLoading = true
        errorMessage = nil

        Task {
            do {
                let response = try await repository.fetchCharacters(
                    page: currentPage,
                    name: searchText.isEmpty ? nil : searchText,
                    status: statusFilter.queryValue
                )
                characters.append(contentsOf: response.results)
                hasMorePages = response.info.next != nil
            } catch {
                if !Task.isCancelled {
                    errorMessage = error.localizedDescription
                    hasMorePages = false
                }
            }
            isLoading = false
        }
    }
}
