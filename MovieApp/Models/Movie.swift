//
//  Movie.swift
//  MovieApp
//
//  Created by Eylül Turalı on 7.08.2026.
//

import UIKit

struct Movie: Codable {
    let posterPath: String
    let title: String
    let genreIDs: [Int]
    let releaseDate: String
    let voteAverage: Double
    
    enum CodingKeys: String, CodingKey {
       case posterPath = "poster_path"
       case title
       case genreIDs = "genre_ids"
       case releaseDate = "release_date"
       case voteAverage = "vote_average"
    }
}

