//
//  CharacterListView+State.swift
//  RickandMortyCharacters
//
//  Created by Harold Villacob on 15/03/26.
//

import SwiftUI

extension CharacterListView {
    @ViewBuilder
    var stateContent: some View {
        switch viewModel.state {
        case .initializing, .loading:
            LoadingView()
        case .loaded(let characters, let isLoadingMore, _):
            characterList(characters: characters, isLoadingMore: isLoadingMore)
        case .failure(let message):
            ErrorView(message: message, onRetry: { viewModel.retry() })
        case .empty:
            emptyStateView
        }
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

    private func characterList(characters: [Character], isLoadingMore: Bool) -> some View {
        ScrollView {
            LazyVStack(spacing: 0) {
                ForEach(characters) { character in
                    NavigationLink(value: CharacterID(value: character.id)) {
                        CharacterRowView(character: character)
                    }
                    .buttonStyle(.plain)
                    .onAppear {
                        viewModel.loadMoreIfNeeded(currentItem: character)
                    }

                    Divider()
                }

                if isLoadingMore {
                    ProgressView()
                        .padding()
                }
            }
            .padding(.horizontal)
        }
    }
}
