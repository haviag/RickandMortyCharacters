//
//  GetCharacterDetailUseCaseTests.swift
//  RickandMortyCharactersTests
//
//  Created by Harold Villacob on 14/03/26.
//

import XCTest
@testable import RickandMortyCharacters

@MainActor
final class GetCharacterDetailUseCaseTests: XCTestCase {

    private var mockRepository: MockCharacterRepository!
    private var useCase: GetCharacterDetailUseCase!

    override func setUp() {
        super.setUp()
        mockRepository = MockCharacterRepository()
        useCase = GetCharacterDetailUseCase(repository: mockRepository)
    }

    override func tearDown() {
        useCase = nil
        mockRepository = nil
        super.tearDown()
    }

    func test_execute_delegatesToRepository() async throws {
        let expected = TestData.makeCharacter(id: 42, name: "Morty Smith")
        mockRepository.fetchCharacterResult = .success(expected)

        let character = try await useCase.execute(id: 42)

        XCTAssertEqual(character.id, 42)
        XCTAssertEqual(character.name, "Morty Smith")
        XCTAssertEqual(mockRepository.fetchCharacterCallArgs.count, 1)
        XCTAssertEqual(mockRepository.fetchCharacterCallArgs[0], 42)
    }

    func test_execute_propagatesError() async {
        mockRepository.fetchCharacterResult = .failure(APIError.requestFailed(statusCode: 404))

        do {
            _ = try await useCase.execute(id: 999)
            XCTFail("Expected error to be thrown")
        } catch let error as APIError {
            XCTAssertEqual(error, .requestFailed(statusCode: 404))
        } catch {
            XCTFail("Unexpected error type: \(error)")
        }
    }
}
