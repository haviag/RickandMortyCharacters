//
//  GetCharactersUseCase.swift
//  RickandMortyCharacters
//
//  Created by Harold Villacob on 14/03/26.
//

import Foundation

protocol GetCharactersUseCaseProtocol: Sendable {
    func execute(page: Int, name: String?, status: String?) async throws -> CharacterResponse
}

final class GetCharactersUseCase: GetCharactersUseCaseProtocol, Sendable {
    private let repository: CharacterListRepositoryProtocol

    init(repository: CharacterListRepositoryProtocol) {
        self.repository = repository
    }

    func execute(page: Int, name: String?, status: String?) async throws -> CharacterResponse {
        try await repository.fetchCharacters(page: page, name: name, status: status)
    }
}
