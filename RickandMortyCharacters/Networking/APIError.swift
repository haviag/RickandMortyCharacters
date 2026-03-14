//
//  APIError.swift
//  RickandMortyCharacters
//
//  Created by Harold Villacob on 13/03/26.
//

import Foundation

nonisolated enum APIError: Error, Equatable, LocalizedError, Sendable {
    case invalidURL
    case requestFailed(statusCode: Int)
    case decodingFailed
    case networkError(String)

    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid URL"
        case .requestFailed(let statusCode):
            return "Request failed with status code \(statusCode)"
        case .decodingFailed:
            return "Failed to decode response"
        case .networkError(let message):
            return message
        }
    }
}
