//
//  CharacterDetailViewModelProtocol.swift
//  RickandMortyCharacters
//
//  Created by Harold Villacob on 15/03/26.
//

import Foundation

@MainActor
protocol CharacterDetailViewModelProtocol: Observable, AnyObject {
    var state: CharacterDetailViewState { get }

    func onAppear()
    func retry()
}
