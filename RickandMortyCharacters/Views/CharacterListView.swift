//
//  CharacterListView.swift
//  RickandMortyCharacters
//
//  Created by Harold Villacob on 13/03/26.
//

import SwiftUI

struct CharacterListView: View {
    @State var viewModel: CharacterListViewModel

    var body: some View {
        NavigationStack {
            Group {
                if viewModel.characters.isEmpty && viewModel.isLoading {
                    LoadingView()
                } else if let error = viewModel.errorMessage, viewModel.characters.isEmpty {
                    ErrorView(message: error, onRetry: viewModel.retry)
                } else if viewModel.characters.isEmpty && !viewModel.isLoading {
                    emptyStateView
                } else {
                    characterList
                }
            }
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
            .navigationDestination(for: Int.self) { characterID in
                CharacterDetailView(
                    viewModel: CharacterDetailViewModel(
                        characterID: characterID,
                        repository: viewModel.repository
                    )
                )
            }
        }
        .onAppear {
            viewModel.onAppear()
        }
    }

    private var characterList: some View {
        List {
            ForEach(viewModel.characters) { character in
                NavigationLink(value: character.id) {
                    CharacterRowView(character: character)
                }
                .onAppear {
                    viewModel.loadMoreIfNeeded(currentItem: character)
                }
            }

            if viewModel.isLoading {
                HStack {
                    Spacer()
                    ProgressView()
                    Spacer()
                }
                .listRowSeparator(.hidden)
            }
        }
        .listStyle(.plain)
    }

    private var emptyStateView: some View {
        VStack(spacing: 12) {
            Image(systemName: "magnifyingglass")
                .font(.largeTitle)
                .foregroundStyle(.secondary)
            Text("No characters found")
                .font(.headline)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}
