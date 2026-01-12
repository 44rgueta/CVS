//
//  CharactersViewModel.swift
//  CVS
//
//  Created by Argueta, Adan on 1/10/26.
//

import Foundation
import Combine

@MainActor
class CharactersViewModel: ObservableObject {
    @Published var characters :[Character] = []
    @Published var searchText :String = ""
    @Published var fetching = false

    private var cancellables = Set<AnyCancellable>()
    private let networkService: NetworkService

    init(networkService: NetworkService) {
        self.networkService = networkService
    }

    func performSearchAPIRequest(searchTerm : String) async {
        fetching = true
        if !searchTerm.isEmpty {
            do {
                let chars = try await networkService.fetchCharacters(searchTerm: searchTerm)
                characters = chars
                fetching = false
            } catch {
                print("Error fetching users: \(error)")
                fetching = false
                characters = []
            }
        } else {
            fetching = false
            characters = []
        }
    }
    
    func removeParamQuerycharacters(string : String) -> String? {
        return string.trimmingCharacters(in: CharacterSet(charactersIn: ";/?:@&=+$,"))
    }
    
}
