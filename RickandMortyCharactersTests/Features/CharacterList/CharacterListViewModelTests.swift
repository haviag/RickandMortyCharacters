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

    private var mockUseCase: MockGetCharactersUseCase!
    private var viewModel: CharacterListViewModel!

    override func setUp() {
        super.setUp()
        mockUseCase = MockGetCharactersUseCase()
        viewModel = CharacterListViewModel(getCharactersUseCase: mockUseCase)
    }

    override func tearDown() {
        viewModel = nil
        mockUseCase = nil
        super.tearDown()
    }

    func test_onAppear_loadsFirstPage() async throws {
        let characters = [TestData.makeCharacter(id: 1), TestData.makeCharacter(id: 2)]
        mockUseCase.executeResult = .success(TestData.makeResponse(characters: characters))

        viewModel.onAppear()

        try await Task.sleep(nanoseconds: 100_000_000)

        guard case .loaded(let loaded, _, let hasMore) = viewModel.state else {
            return XCTFail("Expected .loaded state, got \(viewModel.state)")
        }
        XCTAssertEqual(loaded.count, 2)
        XCTAssertEqual(loaded[0].id, 1)
        XCTAssertEqual(loaded[1].id, 2)
        XCTAssertTrue(hasMore)
        XCTAssertEqual(mockUseCase.executeCallArgs.count, 1)
        XCTAssertEqual(mockUseCase.executeCallArgs[0].page, 1)
    }

    func test_searchTextDidChange_resetsAndPassesName() async throws {
        let characters = [TestData.makeCharacter(id: 1, name: "Morty")]
        mockUseCase.executeResult = .success(TestData.makeResponse(characters: characters))

        viewModel.searchText = "Morty"
        viewModel.searchTextDidChange()

        // Wait for debounce (300ms) + execution
        try await Task.sleep(nanoseconds: 500_000_000)

        guard case .loaded(let loaded, _, _) = viewModel.state else {
            return XCTFail("Expected .loaded state, got \(viewModel.state)")
        }
        XCTAssertEqual(loaded.count, 1)
        XCTAssertEqual(loaded[0].name, "Morty")
        XCTAssertEqual(mockUseCase.executeCallArgs.last?.name, "Morty")
    }

    func test_statusFilterDidChange_passesCorrectStatus() async throws {
        let characters = [TestData.makeCharacter(id: 1, status: .dead)]
        mockUseCase.executeResult = .success(TestData.makeResponse(characters: characters))

        viewModel.statusFilter = .status(.dead)
        viewModel.statusFilterDidChange()

        try await Task.sleep(nanoseconds: 100_000_000)

        guard case .loaded(let loaded, _, _) = viewModel.state else {
            return XCTFail("Expected .loaded state, got \(viewModel.state)")
        }
        XCTAssertEqual(loaded.count, 1)
        XCTAssertEqual(mockUseCase.executeCallArgs.last?.status, "dead")
    }

    func test_loadMoreIfNeeded_appendsNextPage() async throws {
        let page1 = [TestData.makeCharacter(id: 1)]
        mockUseCase.executeResult = .success(TestData.makeResponse(characters: page1))

        viewModel.onAppear()
        try await Task.sleep(nanoseconds: 100_000_000)

        guard case .loaded(let firstLoaded, _, _) = viewModel.state else {
            return XCTFail("Expected .loaded state after first page")
        }

        let page2 = [TestData.makeCharacter(id: 2)]
        mockUseCase.executeResult = .success(TestData.makeResponse(characters: page2, page: 2, hasNext: false))

        viewModel.loadMoreIfNeeded(currentItem: firstLoaded.last!)
        try await Task.sleep(nanoseconds: 100_000_000)

        guard case .loaded(let allLoaded, _, let hasMore) = viewModel.state else {
            return XCTFail("Expected .loaded state after second page")
        }
        XCTAssertEqual(allLoaded.count, 2)
        XCTAssertEqual(allLoaded[0].id, 1)
        XCTAssertEqual(allLoaded[1].id, 2)
        XCTAssertFalse(hasMore)
        XCTAssertEqual(mockUseCase.executeCallArgs.count, 2)
        XCTAssertEqual(mockUseCase.executeCallArgs[1].page, 2)
    }

    func test_onAppear_setsErrorOnFailure() async throws {
        mockUseCase.executeResult = .failure(APIError.networkError("No internet"))

        viewModel.onAppear()
        try await Task.sleep(nanoseconds: 100_000_000)

        guard case .failure(let message) = viewModel.state else {
            return XCTFail("Expected .failure state, got \(viewModel.state)")
        }
        XCTAssertEqual(message, "No internet")
    }
}
