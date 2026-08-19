//
//  SeriesDetail.swift
//  MovieApp
//
//  Created by Eylül Turalı on 13.08.2026.
//

import Foundation

struct SeriesDetail: Codable {
    let id: Int
    let posterPath: String?
    let name: String
    let genres: [Genre]
    let episodeRunTime: [Int]
    let firstAirDate: String
    let overview: String
    let voteAverage: Double

    enum CodingKeys: String, CodingKey {
        case id
        case posterPath = "poster_path"
        case name
        case genres
        case episodeRunTime = "episode_run_time"
        case firstAirDate = "first_air_date"
        case overview
        case voteAverage = "vote_average"
    }
}
