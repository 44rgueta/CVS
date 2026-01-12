//
//  CVSTests.swift
//  CVSTests
//
//  Created by Argueta, Adan (CHICO-C) on 1/10/26.
//

import XCTest
@testable import CVS

@MainActor
final class CharactersViewModelTests: XCTestCase {
    var viewModel: CharactersViewModel!

    override func setUpWithError() throws {
        viewModel = CharactersViewModel(networkService: NetworkService())
    }

    override func tearDownWithError() throws {
        viewModel = nil
    }

    func test_perforRemoveParamQuerycharactersWithCharactersNotAllowed()  {
        
        let searchTerm = "Morty&"
        let cleanSearchTerm = viewModel.removeParamQuerycharacters(string: searchTerm)

        XCTAssertNotEqual(searchTerm, cleanSearchTerm)
    }
    
    func test_perforRemoveParamQuerycharactersWithCharactersAllowed()  {
        
        let searchTerm = "Rick"
        let cleanSearchTerm = viewModel.removeParamQuerycharacters(string: searchTerm)

        XCTAssertEqual(searchTerm, cleanSearchTerm)
    }
}
