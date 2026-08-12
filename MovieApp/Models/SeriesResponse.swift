//
//  SeriesResponse.swift
//  MovieApp
//
//  Created by Eylül Turalı on 11.08.2026.
//

import Foundation

struct SeriesResponse: Codable {
    let page: Int
    let results: [Series]
    let totalPages: Int
    let totalResults: Int
    
    enum CodingKeys: String, CodingKey {
        case page
        case results
        case totalPages = "total_pages"
        case totalResults = "total_results"
    }
}
