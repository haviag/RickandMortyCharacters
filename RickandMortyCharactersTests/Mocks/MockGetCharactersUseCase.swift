//
//  MockGetCharactersUseCase.swift
//  RickandMortyCharactersTests
//
//  Created by Harold Villacob on 14/03/26.
//

import Foundation
@testable import RickandMortyCharacters

final class MockGetCharactersUseCase: GetCharactersUseCaseProtocol, @unchecked Sendable {
    var executeResult: Result<CharacterResponse, Error> = .success(
        CharacterResponse(info: PageInfo(count: 0, pages: 0, next: nil, prev: nil), results: [])
    )
    var executeCallArgs: [(page: Int, name: String?, status: String?)] = []

    func execute(page: Int, name: String?, status: String?) async throws -> CharacterResponse {
        executeCallArgs.append((page: page, name: name, status: status))
        return try executeResult.get()
    }
}
