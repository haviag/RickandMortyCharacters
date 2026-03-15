//
//  CharactersRepositoryTests.swift
//  RickandMortyCharactersTests
//
//  Created by Harold Villacob on 13/03/26.
//

import XCTest
@testable import RickandMortyCharacters

@MainActor
final class CharacterRepositoryTests: XCTestCase {

    private var mockClient: MockAPIClient!
    private var repository: CharacterRepository!

    override func setUp() {
        super.setUp()
        mockClient = MockAPIClient()
        repository = CharacterRepository(apiClient: mockClient)
    }

    override func tearDown() {
        repository = nil
        mockClient = nil
        super.tearDown()
    }

    func test_fetchCharacters_decodesSuccessfully() async throws {
        let dto = TestData.makeResponseDTO()
        mockClient.result = .success(dto)

        let response = try await repository.fetchCharacters(page: 1, name: nil, status: nil)

        XCTAssertEqual(response.results.count, dto.results.count)
        XCTAssertEqual(response.results.first?.id, dto.results.first?.id)
    }

    func test_fetchCharacters_propagatesError() async {
        mockClient.result = .failure(APIError.requestFailed(statusCode: 404))

        do {
            _ = try await repository.fetchCharacters(page: 1, name: nil, status: nil)
            XCTFail("Expected error to be thrown")
        } catch let error as APIError {
            XCTAssertEqual(error, .requestFailed(statusCode: 404))
        } catch {
            XCTFail("Unexpected error type: \(error)")
        }
    }

    func test_characterResponseDTO_decodesFromJSON() throws {
        let json = """
        {
            "info": {
                "count": 826,
                "pages": 42,
                "next": "https://rickandmortyapi.com/api/character?page=2",
                "prev": null
            },
            "results": [
                {
                    "id": 1,
                    "name": "Rick Sanchez",
                    "status": "Alive",
                    "species": "Human",
                    "type": "",
                    "gender": "Male",
                    "origin": { "name": "Earth (C-137)", "url": "https://rickandmortyapi.com/api/location/1" },
                    "location": { "name": "Citadel of Ricks", "url": "https://rickandmortyapi.com/api/location/3" },
                    "image": "https://rickandmortyapi.com/api/character/avatar/1.jpeg",
                    "episode": ["https://rickandmortyapi.com/api/episode/1"],
                    "url": "https://rickandmortyapi.com/api/character/1",
                    "created": "2017-11-04T18:48:46.250Z"
                }
            ]
        }
        """.data(using: .utf8)!

        let dto = try JSONDecoder().decode(CharacterResponseDTO.self, from: json)
        let response = dto.toDomain()

        XCTAssertEqual(response.info.count, 826)
        XCTAssertEqual(response.info.pages, 42)
        XCTAssertNotNil(response.info.next)
        XCTAssertNil(response.info.prev)
        XCTAssertEqual(response.results.count, 1)
        XCTAssertEqual(response.results[0].id, 1)
        XCTAssertEqual(response.results[0].name, "Rick Sanchez")
        XCTAssertEqual(response.results[0].status, .alive)
        XCTAssertEqual(response.results[0].origin.name, "Earth (C-137)")
    }
}
