//
//  Model.swift
//  CVS
//
//  Created by Argueta, Adan (CHICO-C) on 1/10/26.
//

import Foundation

struct SearchResult: Codable, Hashable {
    var results : [Character]?
}

struct Character: Codable, Hashable {
    let name :String?
    let status :String?
    let species :String?
    let type :String?
    let origin :Origin?
    let image :String?
    let created :String?
}

struct Origin: Codable, Hashable {
    let name :String?
    let url :String?
}
