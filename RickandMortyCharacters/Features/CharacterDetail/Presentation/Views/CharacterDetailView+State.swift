//
//  CharacterDetailView+State.swift
//  RickandMortyCharacters
//
//  Created by Harold Villacob on 15/03/26.
//

import SwiftUI

extension CharacterDetailView {
    @ViewBuilder
    var stateContent: some View {
        switch viewModel.state {
        case .initializing, .loading:
            LoadingView()
        case .success(let character):
            characterContent(character)
        case .failure(let message):
            ErrorView(message: message, onRetry: { viewModel.retry() })
        }
    }

    var navigationTitle: String {
        if case .success(let character) = viewModel.state {
            return character.name
        }
        return "Character"
    }

    private func characterContent(_ character: Character) -> some View {
        ScrollView {
            VStack(spacing: 20) {
                AsyncImage(url: URL(string: character.image)) { image in
                    image
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                } placeholder: {
                    Color.gray.opacity(0.3)
                        .aspectRatio(1, contentMode: .fit)
                        .overlay {
                            ProgressView()
                        }
                }
                .clipShape(RoundedRectangle(cornerRadius: 16))
                .padding(.horizontal)

                VStack(spacing: 0) {
                    infoRow(title: "Status", value: character.status.displayName, color: character.status.color)
                    Divider()
                    infoRow(title: "Species", value: character.species)
                    Divider()
                    infoRow(title: "Gender", value: character.gender)
                    Divider()
                    infoRow(title: "Origin", value: character.origin.name)
                    Divider()
                    infoRow(title: "Location", value: character.location.name)
                    Divider()
                    infoRow(title: "Episodes", value: "\(character.episode.count)")
                }
                .background(Color(.systemGroupedBackground))
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .padding(.horizontal)
            }
            .padding(.vertical)
        }
    }

    private func infoRow(title: String, value: String, color: Color? = nil) -> some View {
        HStack {
            Text(title)
                .foregroundStyle(.secondary)
            Spacer()
            if let color {
                HStack(spacing: 6) {
                    Circle()
                        .fill(color)
                        .frame(width: 8, height: 8)
                    Text(value)
                }
            } else {
                Text(value)
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
    }

}
