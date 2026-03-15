//
//  APIClient.swift
//  RickandMortyCharacters
//
//  Created by Harold Villacob on 13/03/26.
//

import Foundation
import os

protocol APIClientProtocol: Sendable {
    func fetch<T: Decodable & Sendable>(url: URL) async throws -> T
}

final class APIClient: APIClientProtocol, Sendable {
    private static let logger = Logger(subsystem: "com.villacob.personal.RickandMortyCharacters", category: "APIClient")
    private static let decoder = JSONDecoder()
    private let session: URLSession

    init(session: URLSession = .shared) {
        self.session = session
    }

    func fetch<T: Decodable & Sendable>(url: URL) async throws -> T {
        Self.logger.info("➡️ REQUEST: \(url.absoluteString)")

        let startTime = CFAbsoluteTimeGetCurrent()
        let (data, response) = try await session.data(from: url)
        let elapsed = CFAbsoluteTimeGetCurrent() - startTime

        guard let httpResponse = response as? HTTPURLResponse else {
            Self.logger.error("❌ Invalid response for \(url.absoluteString)")
            throw APIError.networkError("Invalid response")
        }

        Self.logger.info("⬅️ RESPONSE: \(httpResponse.statusCode) | \(data.count) bytes | \(String(format: "%.2f", elapsed))s | \(url.absoluteString)")

        #if DEBUG
        if let json = try? JSONSerialization.jsonObject(with: data),
           let prettyData = try? JSONSerialization.data(withJSONObject: json, options: .prettyPrinted),
           let prettyBody = String(data: prettyData, encoding: .utf8) {
            Self.logger.debug("📦 BODY:\n\(prettyBody)")
        }
        #endif

        guard (200...299).contains(httpResponse.statusCode) else {
            Self.logger.error("❌ HTTP \(httpResponse.statusCode) for \(url.absoluteString)")
            throw APIError.requestFailed(statusCode: httpResponse.statusCode)
        }

        do {
            let decoded = try Self.decoder.decode(T.self, from: data)
            Self.logger.debug("✅ Decoded \(String(describing: T.self)) successfully")
            return decoded
        } catch {
            Self.logger.error("❌ Decoding failed for \(String(describing: T.self)): \(error.localizedDescription)")
            throw APIError.decodingFailed
        }
    }
}
