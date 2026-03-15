//
//  CharacterStatus+Color.swift
//  RickandMortyCharacters
//

import SwiftUI

extension CharacterStatus {
    var color: Color {
        switch self {
        case .alive: return .green
        case .dead: return .red
        case .unknown: return .gray
        }
    }
}
