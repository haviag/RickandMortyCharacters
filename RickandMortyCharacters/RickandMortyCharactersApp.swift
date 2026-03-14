//
//  RickandMortyCharactersApp.swift
//  RickandMortyCharacters
//
//  Created by Harold Villacob on 13/03/26.
//

import SwiftUI

@main
struct RickandMortyCharactersApp: App {
    var body: some Scene {
        WindowGroup {
            CharacterListView(
                viewModel: CharacterListViewModel(
                    repository: CharacterRepository(
                        apiClient: APIClient()
                    )
                )
            )
        }
    }
}
