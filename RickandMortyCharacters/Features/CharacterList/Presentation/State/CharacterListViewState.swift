//
//  CharacterListViewState.swift
//  RickandMortyCharacters
//
//  Created by Harold Villacob on 15/03/26.
//

import Foundation

enum CharacterListViewState: Sendable {
    case initializing
    case loading
    case loaded(characters: [Character], isLoadingMore: Bool, hasMorePages: Bool)
    case failure(String)
    case empty
}
