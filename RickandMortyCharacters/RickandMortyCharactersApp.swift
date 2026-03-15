//
//  RickandMortyCharactersApp.swift
//  RickandMortyCharacters
//
//  Created by Harold Villacob on 13/03/26.
//

import SwiftUI

@main
struct RickandMortyCharactersApp: App {
    private let repository = CharacterRepository(apiClient: APIClient())

    var body: some Scene {
        WindowGroup {
            let getCharactersUseCase = GetCharactersUseCase(repository: repository)
            let getCharacterDetailUseCase = GetCharacterDetailUseCase(repository: repository)

            CharacterListView(
                viewModel: CharacterListViewModel(
                    getCharactersUseCase: getCharactersUseCase
                ),
                makeDetailViewModel: { characterID in
                    CharacterDetailViewModel(
                        characterID: characterID.value,
                        getCharacterDetailUseCase: getCharacterDetailUseCase
                    )
                }
            )
        }
    }
}
