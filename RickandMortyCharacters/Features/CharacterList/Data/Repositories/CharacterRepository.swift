//
//  CharacterRepository.swift
//  RickandMortyCharacters
//
//  Created by Harold Villacob on 13/03/26.
//

import Foundation

final class CharacterRepository: CharacterListRepositoryProtocol, CharacterDetailRepositoryProtocol, Sendable {
    private let apiClient: APIClientProtocol

    init(apiClient: APIClientProtocol) {
        self.apiClient = apiClient
    }

    func fetchCharacters(page: Int, name: String?, status: String?) async throws -> CharacterResponse {
        guard let url = APIEndpoint.characterList(page: page, name: name, status: status).url else {
            throw APIError.invalidURL
        }
        let dto: CharacterResponseDTO = try await apiClient.fetch(url: url)
        return dto.toDomain()
    }

    func fetchCharacter(id: Int) async throws -> Character {
        guard let url = APIEndpoint.characterDetail(id: id).url else {
            throw APIError.invalidURL
        }
        let dto: CharacterDTO = try await apiClient.fetch(url: url)
        return dto.toDomain()
    }
}
