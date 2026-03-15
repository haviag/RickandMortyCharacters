//
//  Character.swift
//  RickandMortyCharacters
//
//  Created by Harold Villacob on 13/03/26.
//

import Foundation

struct CharacterResponse: Sendable {
    let info: PageInfo
    let results: [Character]
}

struct PageInfo: Sendable {
    let count: Int
    let pages: Int
    let next: String?
    let prev: String?
}

struct Character: Identifiable, Equatable, Sendable {
    let id: Int
    let name: String
    let status: CharacterStatus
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

struct Location: Equatable, Sendable {
    let name: String
    let url: String
}
