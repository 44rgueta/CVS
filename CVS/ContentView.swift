//
//  ContentView.swift
//  CVS
//
//  Created by Argueta, Adan (CHICO-C) on 1/10/26.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = CharactersViewModel(networkService: NetworkService())
    
    var body: some View {
        NavigationStack {
            VStack{
                if viewModel.fetching {
                    ProgressView()
                } else {
                    List(viewModel.characters, id: \.self) { character in
                        NavigationLink(value: character) {
                            HStack {
                                if let name = character.name {
                                    Text(name)
                                }
                                if let species = character.species {
                                    Text(species).font(.footnote)
                                }
                                Spacer()
                                if let image = character.image {
                                    AsyncImage(url: URL(string: image)) { image in
                                        if let loadedImage = image.image {
                                            loadedImage
                                                .resizable()
                                                .scaledToFill()
                                        }
                                    }
                                    .frame(width: 30, height: 30)
                                    .fixedSize(horizontal: true, vertical: true)
                                }
                            }
                        }
                    }
                    .navigationDestination(for: Character.self) { character in
                        CharacterDetail(character: character)
                    }
                }
            }
            .searchable(text: $viewModel.searchText, prompt: "Enter a character")
            .navigationTitle("Rick and Morty")
            .onChange(of: viewModel.searchText, { _, search in
                viewModel.searchText = viewModel.removeParamQuerycharacters(string: search) ?? ""
                Task {
                    await viewModel.performSearchAPIRequest(searchTerm: viewModel.searchText)
                }
            })
        }
    }
}

#Preview {
    ContentView()
}
