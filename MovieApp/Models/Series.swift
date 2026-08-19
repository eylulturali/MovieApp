//
//  Series.swift
//  MovieApp
//
//  Created by Eylül Turalı on 11.08.2026.
//

import Foundation

struct Series: Codable {
    let id: Int
    let posterPath: String?
    let name: String
    let genreIDs: [Int]
    let firstAirDate: String
    let voteAverage: Double

    enum CodingKeys: String, CodingKey {
        case id
        case posterPath = "poster_path"
        case name
        case genreIDs = "genre_ids"
        case firstAirDate = "first_air_date"
        case voteAverage = "vote_average"
    }
}
