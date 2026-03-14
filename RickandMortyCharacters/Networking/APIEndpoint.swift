//
//  APIEndpoint.swift
//  RickandMortyCharacters
//
//  Created by Harold Villacob on 13/03/26.
//

import Foundation

nonisolated enum APIEndpoint {
    private static let baseURL = "https://rickandmortyapi.com/api"

    case characterList(page: Int, name: String?, status: String?)
    case characterDetail(id: Int)

    var url: URL? {
        switch self {
        case .characterList(let page, let name, let status):
            var components = URLComponents(string: "\(Self.baseURL)/character")
            var queryItems = [URLQueryItem(name: "page", value: "\(page)")]
            if let name, !name.isEmpty {
                queryItems.append(URLQueryItem(name: "name", value: name))
            }
            if let status, !status.isEmpty {
                queryItems.append(URLQueryItem(name: "status", value: status))
            }
            components?.queryItems = queryItems
            return components?.url

        case .characterDetail(let id):
            return URL(string: "\(Self.baseURL)/character/\(id)")
        }
    }
}
