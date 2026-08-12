//
//  SeriesViewModel.swift
//  MovieApp
//
//  Created by Eylül Turalı on 11.08.2026.
//

import Foundation

class SeriesViewModel {
    var series: [Series] = []
    let networkService = NetworkService()
    
    func getSeries() async {
        do {
            let fetchedSeries = try await networkService.getSeries()
            series = fetchedSeries
        } catch {
            print(error)
        }
    }
}
