//
//  CharacterResponseDTO.swift
//  RickandMortyCharacters
//
//  Created by Harold Villacob on 15/03/26.
//

import Foundation

struct CharacterResponseDTO: Decodable, Sendable {
    let info: PageInfoDTO
    let results: [CharacterDTO]

    func toDomain() -> CharacterResponse {
        CharacterResponse(
            info: info.toDomain(),
            results: results.map { $0.toDomain() }
        )
    }
}

struct PageInfoDTO: Decodable, Sendable {
    let count: Int
    let pages: Int
    let next: String?
    let prev: String?

    func toDomain() -> PageInfo {
        PageInfo(count: count, pages: pages, next: next, prev: prev)
    }
}

struct CharacterDTO: Decodable, Sendable {
    let id: Int
    let name: String
    let status: String
    let species: String
    let type: String
    let gender: String
    let origin: LocationDTO
    let location: LocationDTO
    let image: String
    let episode: [String]
    let url: String
    let created: String

    func toDomain() -> Character {
        Character(
            id: id,
            name: name,
            status: CharacterStatus(from: status),
            species: species,
            type: type,
            gender: gender,
            origin: origin.toDomain(),
            location: location.toDomain(),
            image: image,
            episode: episode,
            url: url,
            created: created
        )
    }
}

struct LocationDTO: Decodable, Sendable {
    let name: String
    let url: String

    func toDomain() -> Location {
        Location(name: name, url: url)
    }
}
