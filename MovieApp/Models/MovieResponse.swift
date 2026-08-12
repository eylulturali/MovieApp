//
//  MovieResponse.swift
//  MovieApp
//
//  Created by Eylül Turalı on 7.08.2026.
//

import Foundation

struct MovieResponse: Codable {
    let page: Int
    let results: [Movie]
    let totalPages: Int
    let totalResults: Int
    
    enum CodingKeys: String, CodingKey {
      case page
      case results
      case totalPages = "total_pages"
      case totalResults = "total_results"
       }
}
