//
//  MockGetCharacterDetailUseCase.swift
//  RickandMortyCharactersTests
//
//  Created by Harold Villacob on 14/03/26.
//

import Foundation
@testable import RickandMortyCharacters

final class MockGetCharacterDetailUseCase: GetCharacterDetailUseCaseProtocol, @unchecked Sendable {
    var executeResult: Result<Character, Error> = .failure(APIError.invalidURL)
    var executeCallArgs: [Int] = []

    func execute(id: Int) async throws -> Character {
        executeCallArgs.append(id)
        return try executeResult.get()
    }
}
