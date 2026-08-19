//
//  MovieDetail.swift
//  MovieApp
//
//  Created by Eylül Turalı on 13.08.2026.
//

import Foundation

struct MovieDetail: Codable {
    let id: Int
    let posterPath: String?
    let title: String
    let genres: [Genre]
    let runtime: Int?
    let releaseDate: String
    let overview: String
    let voteAverage: Double

    enum CodingKeys: String, CodingKey {
        case id
        case posterPath = "poster_path"
        case title
        case genres
        case runtime
        case releaseDate = "release_date"
        case overview
        case voteAverage = "vote_average"
    }
}

struct Genre: Codable {
    let id: Int
    let name: String
}
