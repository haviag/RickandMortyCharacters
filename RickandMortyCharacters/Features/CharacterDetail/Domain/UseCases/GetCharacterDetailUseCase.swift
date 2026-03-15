//
//  GetCharacterDetailUseCase.swift
//  RickandMortyCharacters
//
//  Created by Harold Villacob on 14/03/26.
//

import Foundation

protocol GetCharacterDetailUseCaseProtocol: Sendable {
    func execute(id: Int) async throws -> Character
}

final class GetCharacterDetailUseCase: GetCharacterDetailUseCaseProtocol, Sendable {
    private let repository: CharacterDetailRepositoryProtocol

    init(repository: CharacterDetailRepositoryProtocol) {
        self.repository = repository
    }

    func execute(id: Int) async throws -> Character {
        try await repository.fetchCharacter(id: id)
    }
}
