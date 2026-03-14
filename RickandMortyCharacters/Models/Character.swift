//
//  Character.swift
//  RickandMortyCharacters
//
//  Created by Harold Villacob on 13/03/26.
//

import Foundation

nonisolated struct CharacterResponse: Decodable, Sendable {
    let info: PageInfo
    let results: [Character]
}

nonisolated struct PageInfo: Decodable, Sendable {
    let count: Int
    let pages: Int
    let next: String?
    let prev: String?
}

nonisolated struct Character: Decodable, Identifiable, Equatable, Sendable {
    let id: Int
    let name: String
    let status: String
    let species: String
    let type: String
    let gender: String
    let origin: Location
    let location: Location
    let image: String
    let episode: [String]
    let url: String
    let created: String
}

nonisolated struct Location: Decodable, Equatable, Sendable {
    let name: String
    let url: String
}
