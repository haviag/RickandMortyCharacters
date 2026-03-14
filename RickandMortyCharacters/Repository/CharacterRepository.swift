//
//  CharacterRepository.swift
//  RickandMortyCharacters
//
//  Created by Harold Villacob on 13/03/26.
//

import Foundation

nonisolated protocol CharacterRepositoryProtocol: Sendable {
    func fetchCharacters(page: Int, name: String?, status: String?) async throws -> CharacterResponse
    func fetchCharacter(id: Int) async throws -> Character
}

nonisolated final class CharacterRepository: CharacterRepositoryProtocol, Sendable {
    private let apiClient: APIClientProtocol

    init(apiClient: APIClientProtocol) {
        self.apiClient = apiClient
    }

    func fetchCharacters(page: Int, name: String?, status: String?) async throws -> CharacterResponse {
        guard let url = APIEndpoint.characterList(page: page, name: name, status: status).url else {
            throw APIError.invalidURL
        }
        return try await apiClient.fetch(url: url)
    }

    func fetchCharacter(id: Int) async throws -> Character {
        guard let url = APIEndpoint.characterDetail(id: id).url else {
            throw APIError.invalidURL
        }
        return try await apiClient.fetch(url: url)
    }
}
