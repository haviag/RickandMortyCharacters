//
//  CharacterStatus.swift
//  RickandMortyCharacters
//
//  Created by Harold Villacob on 13/03/26.
//

import Foundation

enum CharacterStatusFilter: CaseIterable, Sendable, Equatable, Hashable {
    case all
    case status(CharacterStatus)

    static var allCases: [CharacterStatusFilter] {
        [.all] + CharacterStatus.allCases.map { .status($0) }
    }

    var displayName: String {
        switch self {
        case .all: return "All"
        case .status(let status): return status.displayName
        }
    }

    var queryValue: String? {
        switch self {
        case .all: return nil
        case .status(let status): return status.rawValue
        }
    }
}
