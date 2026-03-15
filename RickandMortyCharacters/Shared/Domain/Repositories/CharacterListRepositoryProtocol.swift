//
//  CharacterListRepositoryProtocol.swift
//  RickandMortyCharacters
//
//  Created by Harold Villacob on 15/03/26.
//

import Foundation

protocol CharacterListRepositoryProtocol: Sendable {
    func fetchCharacters(page: Int, name: String?, status: String?) async throws -> CharacterResponse
}
