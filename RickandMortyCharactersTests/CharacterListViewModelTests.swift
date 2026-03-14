//
//  CharactersListViewModelTests.swift
//  RickandMortyCharactersTests
//
//  Created by Harold Villacob on 13/03/26.
//

import XCTest
@testable import RickandMortyCharacters

@MainActor
final class CharacterListViewModelTests: XCTestCase {

    private var mockRepository: MockCharacterRepository!
    private var viewModel: CharacterListViewModel!

    override func setUp() {
        super.setUp()
        mockRepository = MockCharacterRepository()
        viewModel = CharacterListViewModel(repository: mockRepository)
    }

    override func tearDown() {
        viewModel = nil
        mockRepository = nil
        super.tearDown()
    }

    func test_onAppear_loadsFirstPage() async throws {
        let characters = [TestData.makeCharacter(id: 1), TestData.makeCharacter(id: 2)]
        mockRepository.fetchCharactersResult = .success(TestData.makeResponse(characters: characters))

        viewModel.onAppear()

        // Wait for the async task to complete
        try await Task.sleep(nanoseconds: 100_000_000)

        XCTAssertEqual(viewModel.characters.count, 2)
        XCTAssertEqual(viewModel.characters[0].id, 1)
        XCTAssertEqual(viewModel.characters[1].id, 2)
        XCTAssertNil(viewModel.errorMessage)
        XCTAssertTrue(viewModel.hasMorePages)
        XCTAssertEqual(mockRepository.fetchCharactersCallArgs.count, 1)
        XCTAssertEqual(mockRepository.fetchCharactersCallArgs[0].page, 1)
    }

    func test_searchTextDidChange_resetsAndPassesName() async throws {
        let characters = [TestData.makeCharacter(id: 1, name: "Morty")]
        mockRepository.fetchCharactersResult = .success(TestData.makeResponse(characters: characters))

        viewModel.searchText = "Morty"
        viewModel.searchTextDidChange()

        // Wait for debounce (300ms) + execution
        try await Task.sleep(nanoseconds: 500_000_000)

        XCTAssertEqual(viewModel.characters.count, 1)
        XCTAssertEqual(viewModel.characters[0].name, "Morty")
        XCTAssertEqual(mockRepository.fetchCharactersCallArgs.last?.name, "Morty")
    }

    func test_statusFilterDidChange_passesCorrectStatus() async throws {
        let characters = [TestData.makeCharacter(id: 1, status: "Dead")]
        mockRepository.fetchCharactersResult = .success(TestData.makeResponse(characters: characters))

        viewModel.statusFilter = .dead
        viewModel.statusFilterDidChange()

        try await Task.sleep(nanoseconds: 100_000_000)

        XCTAssertEqual(viewModel.characters.count, 1)
        XCTAssertEqual(mockRepository.fetchCharactersCallArgs.last?.status, "dead")
    }

    func test_loadMoreIfNeeded_appendsNextPage() async throws {
        let page1 = [TestData.makeCharacter(id: 1)]
        mockRepository.fetchCharactersResult = .success(TestData.makeResponse(characters: page1))

        viewModel.onAppear()
        try await Task.sleep(nanoseconds: 100_000_000)

        let page2 = [TestData.makeCharacter(id: 2)]
        mockRepository.fetchCharactersResult = .success(TestData.makeResponse(characters: page2, page: 2, hasNext: false))

        viewModel.loadMoreIfNeeded(currentItem: viewModel.characters.last!)
        try await Task.sleep(nanoseconds: 100_000_000)

        XCTAssertEqual(viewModel.characters.count, 2)
        XCTAssertEqual(viewModel.characters[0].id, 1)
        XCTAssertEqual(viewModel.characters[1].id, 2)
        XCTAssertFalse(viewModel.hasMorePages)
        XCTAssertEqual(mockRepository.fetchCharactersCallArgs.count, 2)
        XCTAssertEqual(mockRepository.fetchCharactersCallArgs[1].page, 2)
    }

    func test_onAppear_setsErrorOnFailure() async throws {
        mockRepository.fetchCharactersResult = .failure(APIError.networkError("No internet"))

        viewModel.onAppear()
        try await Task.sleep(nanoseconds: 100_000_000)

        XCTAssertTrue(viewModel.characters.isEmpty)
        XCTAssertNotNil(viewModel.errorMessage)
        XCTAssertEqual(viewModel.errorMessage, "No internet")
    }
}
