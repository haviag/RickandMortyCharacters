//
//  StatusFilterView.swift
//  RickandMortyCharacters
//
//  Created by Harold Villacob on 13/03/26.
//

import SwiftUI

struct StatusFilterView: View {
    @Binding var selection: CharacterStatusFilter

    var body: some View {
        Menu {
            ForEach(CharacterStatusFilter.allCases, id: \.self) { filter in
                Button {
                    selection = filter
                } label: {
                    if filter == selection {
                        Label(filter.displayName, systemImage: "checkmark")
                    } else {
                        Text(filter.displayName)
                    }
                }
            }
        } label: {
            Label("Filter", systemImage: "line.3.horizontal.decrease.circle")
        }
    }
}
