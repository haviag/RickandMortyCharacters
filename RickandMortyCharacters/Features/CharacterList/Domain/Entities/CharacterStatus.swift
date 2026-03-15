//
//  CharacterStatus.swift
//  RickandMortyCharacters
//
//  Created by Harold Villacob on 15/03/26.
//

import Foundation

enum CharacterStatus: String, Sendable, Equatable, CaseIterable {
    case alive
    case dead
    case unknown

    init(from rawValue: String) {
        self = CharacterStatus(rawValue: rawValue.lowercased()) ?? .unknown
    }

    var displayName: String {
        rawValue.capitalized
    }
}
