//
//  MockCharacterRepository.swift
//  RickandMortyCharactersTests
//
//  Created by Harold Villacob on 13/03/26.
//

import Foundation
@testable import RickandMortyCharacters

final class MockCharacterRepository: CharacterListRepositoryProtocol, CharacterDetailRepositoryProtocol, @unchecked Sendable {
    var fetchCharactersResult: Result<CharacterResponse, Error> = .success(
        CharacterResponse(info: PageInfo(count: 0, pages: 0, next: nil, prev: nil), results: [])
    )
    var fetchCharacterResult: Result<Character, Error> = .failure(APIError.invalidURL)

    var fetchCharactersCallArgs: [(page: Int, name: String?, status: String?)] = []
    var fetchCharacterCallArgs: [Int] = []

    func fetchCharacters(page: Int, name: String?, status: String?) async throws -> CharacterResponse {
        fetchCharactersCallArgs.append((page: page, name: name, status: status))
        return try fetchCharactersResult.get()
    }

    func fetchCharacter(id: Int) async throws -> Character {
        fetchCharacterCallArgs.append(id)
        return try fetchCharacterResult.get()
    }
}
