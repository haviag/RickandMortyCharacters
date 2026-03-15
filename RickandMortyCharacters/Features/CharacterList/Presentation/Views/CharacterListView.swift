//
//  CharacterListView.swift
//  RickandMortyCharacters
//
//  Created by Harold Villacob on 13/03/26.
//

import SwiftUI

struct CharacterListView<VM: CharacterListViewModelProtocol, DetailVM: CharacterDetailViewModelProtocol>: View {
    @State var viewModel: VM
    let makeDetailViewModel: (CharacterID) -> DetailVM

    var body: some View {
        NavigationStack {
            stateContent
                .navigationTitle("Characters")
                .searchable(text: $viewModel.searchText, prompt: "Search characters")
                .onChange(of: viewModel.searchText) {
                    viewModel.searchTextDidChange()
                }
                .toolbar {
                    ToolbarItem(placement: .topBarTrailing) {
                        StatusFilterView(selection: $viewModel.statusFilter)
                    }
                }
                .onChange(of: viewModel.statusFilter) {
                    viewModel.statusFilterDidChange()
                }
                .navigationDestination(for: CharacterID.self) { characterID in
                    CharacterDetailView(
                        viewModel: makeDetailViewModel(characterID)
                    )
                }
        }
        .onAppear {
            viewModel.onAppear()
        }
    }
}
