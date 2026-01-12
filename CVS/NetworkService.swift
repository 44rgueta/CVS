//
//  NetworkService.swift
//  CVS
//
//  Created by Argueta, Adan (CHICO-C) on 1/10/26.
//
import Foundation

class NetworkService {
    func fetchCharacters(searchTerm: String) async throws -> [Character] {
        guard let url = URL(string: "https://rickandmortyapi.com/api/character/?name= \(searchTerm)") else {
            throw NSError(domain: "", code: -1, userInfo: [NSLocalizedDescriptionKey: "Error"])
        }
        let (data, response)  = try await URLSession.shared.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse, (200...299).contains(httpResponse.statusCode) else {
            throw NSError(domain: "", code: -1, userInfo: [NSLocalizedDescriptionKey: "Server error"])
        }
        let result = try JSONDecoder().decode(SearchResult.self, from: data)
        return result.results ?? []
    }
}
