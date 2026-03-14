//
//  CharacterStatus.swift
//  RickandMortyCharacters
//
//  Created by Harold Villacob on 13/03/26.
//

import Foundation

nonisolated enum CharacterStatusFilter: String, CaseIterable, Sendable {
    case all
    case alive
    case dead
    case unknown

    var displayName: String {
        switch self {
        case .all: return "All"
        case .alive: return "Alive"
        case .dead: return "Dead"
        case .unknown: return "Unknown"
        }
    }

    var queryValue: String? {
        switch self {
        case .all: return nil
        case .alive: return "alive"
        case .dead: return "dead"
        case .unknown: return "unknown"
        }
    }
}
