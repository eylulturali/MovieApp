//
//  NetworkService.swift
//  MovieApp
//
//  Created by Eylül Turalı on 7.08.2026.
//

import Foundation

struct NetworkService {
    
    func getMovies() async throws -> [Movie] {
        let endpoint = "https://api.themoviedb.org/3/movie/popular?language=en-US&page=1"
        
        guard let url = URL(string: endpoint) else {
            throw NetworkError.invalidURL
        }
        
        var request = URLRequest(url: url)
        request.setValue("Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiJiNDA4ZTUxNWQ4Mzg3ZTlhNWI0N2ZhZDkzZWQ4YWFlMiIsIm5iZiI6MTc4NjEwNTI0MC4wMiwic3ViIjoiNmE3NWNkOThmYjdjZDUwYzYwM2EwODZiIiwic2NvcGVzIjpbImFwaV9yZWFkIl0sInZlcnNpb24iOjF9.s04QgfqhsmUVZDgD-Gyyr2vgB-NDKz9iT-E-0c6sITM", forHTTPHeaderField: "Authorization")
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        
        let (data, response) = try await URLSession.shared.data(for: request)
        
        guard let response = response as? HTTPURLResponse,
              response.statusCode == 200 else {
            throw NetworkError.invalidResponse
        }
        
        do {
            let decoder = JSONDecoder()
            let movieResponse = try decoder.decode(MovieResponse.self, from: data)
            
            return movieResponse.results
        } catch {
            throw NetworkError.invalidData
        }
    }
    
    func getSeries() async throws -> [Series] {
        let endpoint = "https://api.themoviedb.org/3/tv/popular?language=en-US&page=1"
        
        guard let url = URL(string: endpoint) else {
            throw NetworkError.invalidURL
        }
        
        var request = URLRequest(url: url)
        request.setValue("Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiJiNDA4ZTUxNWQ4Mzg3ZTlhNWI0N2ZhZDkzZWQ4YWFlMiIsIm5iZiI6MTc4NjEwNTI0MC4wMiwic3ViIjoiNmE3NWNkOThmYjdjZDUwYzYwM2EwODZiIiwic2NvcGVzIjpbImFwaV9yZWFkIl0sInZlcnNpb24iOjF9.s04QgfqhsmUVZDgD-Gyyr2vgB-NDKz9iT-E-0c6sITM", forHTTPHeaderField: "Authorization")
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        
        let (data, response) = try await URLSession.shared.data(for: request)
        
        guard let response = response as? HTTPURLResponse,
              response.statusCode == 200 else {
            throw NetworkError.invalidResponse
        }
        
        do {
            let decoder = JSONDecoder()
            let seriesResponse = try decoder.decode(SeriesResponse.self, from: data)
            
            return seriesResponse.results
        } catch {
            throw NetworkError.invalidData
        }
    }
}

enum NetworkError: Error {
    case invalidURL
    case invalidResponse
    case invalidData
}
