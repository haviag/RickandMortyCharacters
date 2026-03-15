//
//  CharacterDetailViewModel.swift
//  RickandMortyCharacters
//
//  Created by Harold Villacob on 13/03/26.
//

import Foundation

@MainActor
@Observable
final class CharacterDetailViewModel: CharacterDetailViewModelProtocol {
    private(set) var state: CharacterDetailViewState = .initializing

    private let characterID: Int
    private let getCharacterDetailUseCase: GetCharacterDetailUseCaseProtocol

    init(characterID: Int, getCharacterDetailUseCase: GetCharacterDetailUseCaseProtocol) {
        self.characterID = characterID
        self.getCharacterDetailUseCase = getCharacterDetailUseCase
    }

    func onAppear() {
        guard case .initializing = state else { return }
        state = .loading

        Task {
            do {
                let character = try await getCharacterDetailUseCase.execute(id: characterID)
                state = .success(character)
            } catch {
                state = .failure(error.localizedDescription)
            }
        }
    }

    func retry() {
        state = .initializing
        onAppear()
    }
}
