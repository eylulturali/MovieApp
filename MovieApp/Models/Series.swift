//
//  Series.swift
//  MovieApp
//
//  Created by Eylül Turalı on 11.08.2026.
//

import Foundation


struct Series: Codable {
    let posterPath: String
    let name: String
    let genreIDs: [Int]
    let firstAirDate: String
    let voteAvarage: Double
    
    enum CodingKeys: String, CodingKey {
        case posterPath = "poster_path"
        case name
        case genreIDs = "genre_ids"
        case firstAirDate = "first_air_date"
        case voteAvarage = "vote_average"
        
    }
}
