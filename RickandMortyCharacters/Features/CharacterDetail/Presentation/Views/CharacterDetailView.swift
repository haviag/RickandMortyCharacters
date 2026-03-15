//
//  CharacterDetailView.swift
//  RickandMortyCharacters
//
//  Created by Harold Villacob on 13/03/26.
//

import SwiftUI

struct CharacterDetailView<VM: CharacterDetailViewModelProtocol>: View {
    @State var viewModel: VM

    var body: some View {
        stateContent
            .navigationTitle(navigationTitle)
            .navigationBarTitleDisplayMode(.inline)
            .onAppear {
                viewModel.onAppear()
            }
    }
}
