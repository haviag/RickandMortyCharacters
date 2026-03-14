//
//  MockCAPIClient.swift
//  RickandMortyCharactersTests
//
//  Created by Harold Villacob on 13/03/26.
//

import Foundation
@testable import RickandMortyCharacters

nonisolated final class MockAPIClient: APIClientProtocol, @unchecked Sendable {
    var result: Result<Any, Error> = .success(())

    func fetch<T: Decodable & Sendable>(url: URL) async throws -> T {
        switch result {
        case .success(let value):
            guard let typed = value as? T else {
                throw APIError.decodingFailed
            }
            return typed
        case .failure(let error):
            throw error
        }
    }
}
