//
//  TestData.swift
//  RickandMortyCharactersTests
//
//  Created by Harold Villacob on 13/03/26.
//

import Foundation
@testable import RickandMortyCharacters

enum TestData {
    static func makeCharacter(
        id: Int = 1,
        name: String = "Rick Sanchez",
        status: CharacterStatus = .alive,
        species: String = "Human",
        type: String = "",
        gender: String = "Male",
        originName: String = "Earth (C-137)",
        locationName: String = "Citadel of Ricks",
        image: String = "https://rickandmortyapi.com/api/character/avatar/1.jpeg",
        episodeCount: Int = 51
    ) -> Character {
        Character(
            id: id,
            name: name,
            status: status,
            species: species,
            type: type,
            gender: gender,
            origin: Location(name: originName, url: ""),
            location: Location(name: locationName, url: ""),
            image: image,
            episode: (1...episodeCount).map { "https://rickandmortyapi.com/api/episode/\($0)" },
            url: "https://rickandmortyapi.com/api/character/\(id)",
            created: "2017-11-04T18:48:46.250Z"
        )
    }

    static func makeResponse(
        characters: [Character]? = nil,
        page: Int = 1,
        totalPages: Int = 2,
        hasNext: Bool = true
    ) -> CharacterResponse {
        let chars = characters ?? [makeCharacter()]
        return CharacterResponse(
            info: PageInfo(
                count: chars.count,
                pages: totalPages,
                next: hasNext ? "https://rickandmortyapi.com/api/character?page=\(page + 1)" : nil,
                prev: page > 1 ? "https://rickandmortyapi.com/api/character?page=\(page - 1)" : nil
            ),
            results: chars
        )
    }

    // MARK: - DTO Factories

    static func makeCharacterDTO(
        id: Int = 1,
        name: String = "Rick Sanchez",
        status: String = "Alive",
        species: String = "Human",
        type: String = "",
        gender: String = "Male",
        originName: String = "Earth (C-137)",
        locationName: String = "Citadel of Ricks",
        image: String = "https://rickandmortyapi.com/api/character/avatar/1.jpeg",
        episodeCount: Int = 51
    ) -> CharacterDTO {
        CharacterDTO(
            id: id,
            name: name,
            status: status,
            species: species,
            type: type,
            gender: gender,
            origin: LocationDTO(name: originName, url: ""),
            location: LocationDTO(name: locationName, url: ""),
            image: image,
            episode: (1...episodeCount).map { "https://rickandmortyapi.com/api/episode/\($0)" },
            url: "https://rickandmortyapi.com/api/character/\(id)",
            created: "2017-11-04T18:48:46.250Z"
        )
    }

    static func makeResponseDTO(
        characters: [CharacterDTO]? = nil,
        page: Int = 1,
        totalPages: Int = 2,
        hasNext: Bool = true
    ) -> CharacterResponseDTO {
        let chars = characters ?? [makeCharacterDTO()]
        return CharacterResponseDTO(
            info: PageInfoDTO(
                count: chars.count,
                pages: totalPages,
                next: hasNext ? "https://rickandmortyapi.com/api/character?page=\(page + 1)" : nil,
                prev: page > 1 ? "https://rickandmortyapi.com/api/character?page=\(page - 1)" : nil
            ),
            results: chars
        )
    }
}
