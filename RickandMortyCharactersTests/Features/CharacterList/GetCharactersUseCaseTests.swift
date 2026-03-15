//
//  GetCharactersUseCaseTests.swift
//  RickandMortyCharactersTests
//
//  Created by Harold Villacob on 14/03/26.
//

import XCTest
@testable import RickandMortyCharacters

@MainActor
final class GetCharactersUseCaseTests: XCTestCase {

    private var mockRepository: MockCharacterRepository!
    private var useCase: GetCharactersUseCase!

    override func setUp() {
        super.setUp()
        mockRepository = MockCharacterRepository()
        useCase = GetCharactersUseCase(repository: mockRepository)
    }

    override func tearDown() {
        useCase = nil
        mockRepository = nil
        super.tearDown()
    }

    func test_execute_delegatesToRepository() async throws {
        let expected = TestData.makeResponse()
        mockRepository.fetchCharactersResult = .success(expected)

        let response = try await useCase.execute(page: 1, name: "Rick", status: "alive")

        XCTAssertEqual(response.results.count, expected.results.count)
        XCTAssertEqual(response.results.first?.id, expected.results.first?.id)
        XCTAssertEqual(mockRepository.fetchCharactersCallArgs.count, 1)
        XCTAssertEqual(mockRepository.fetchCharactersCallArgs[0].page, 1)
        XCTAssertEqual(mockRepository.fetchCharactersCallArgs[0].name, "Rick")
        XCTAssertEqual(mockRepository.fetchCharactersCallArgs[0].status, "alive")
    }

    func test_execute_propagatesError() async {
        mockRepository.fetchCharactersResult = .failure(APIError.networkError("No internet"))

        do {
            _ = try await useCase.execute(page: 1, name: nil, status: nil)
            XCTFail("Expected error to be thrown")
        } catch let error as APIError {
            XCTAssertEqual(error, .networkError("No internet"))
        } catch {
            XCTFail("Unexpected error type: \(error)")
        }
    }
}
