//
//  CharacterDetailViewState.swift
//  RickandMortyCharacters
//
//  Created by Harold Villacob on 14/03/26.
//

import Foundation

enum CharacterDetailViewState: Sendable {
    case initializing
    case loading
    case success(Character)
    case failure(String)
}
