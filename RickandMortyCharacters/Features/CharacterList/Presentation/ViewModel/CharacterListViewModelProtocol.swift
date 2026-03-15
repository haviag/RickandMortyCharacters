//
//  CharacterListViewModelProtocol.swift
//  RickandMortyCharacters
//
//  Created by Harold Villacob on 15/03/26.
//

import Foundation

@MainActor
protocol CharacterListViewModelProtocol: Observable, AnyObject {
    var state: CharacterListViewState { get }
    var searchText: String { get set }
    var statusFilter: CharacterStatusFilter { get set }

    func onAppear()
    func searchTextDidChange()
    func statusFilterDidChange()
    func loadMoreIfNeeded(currentItem: Character)
    func retry()
}
