//
//  CharacterDetailRepositoryProtocol.swift
//  RickandMortyCharacters
//
//  Created by Harold Villacob on 15/03/26.
//

import Foundation

protocol CharacterDetailRepositoryProtocol: Sendable {
    func fetchCharacter(id: Int) async throws -> Character
}
