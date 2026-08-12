//
//  MovieViewModel.swift
//  MovieApp
//
//  Created by Eylül Turalı on 7.08.2026.
//

import Foundation

class MovieViewModel {
    var movies: [Movie] = []
    let networkService = NetworkService()
    
    func getMovies() async {
        do {
            let fetchedMovies = try await networkService.getMovies()
            movies = fetchedMovies
        } catch {
            print(error)
        }
    }
}
