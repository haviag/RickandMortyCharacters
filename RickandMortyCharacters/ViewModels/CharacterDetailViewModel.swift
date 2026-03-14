//
//  CharacterDetailViewModel.swift
//  RickandMortyCharacters
//
//  Created by Harold Villacob on 13/03/26.
//

import Foundation

@Observable
final class CharacterDetailViewModel {
    private(set) var character: Character?
    private(set) var isLoading = false
    private(set) var errorMessage: String?

    private let characterID: Int
    private let repository: CharacterRepositoryProtocol

    init(characterID: Int, repository: CharacterRepositoryProtocol) {
        self.characterID = characterID
        self.repository = repository
    }

    func onAppear() {
        guard character == nil else { return }
        isLoading = true
        errorMessage = nil

        Task {
            do {
                character = try await repository.fetchCharacter(id: characterID)
            } catch {
                errorMessage = error.localizedDescription
            }
            isLoading = false
        }
    }

    func retry() {
        character = nil
        onAppear()
    }
}
