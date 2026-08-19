//
//  NetworkService.swift
//  MovieApp
//
//  Created by Eylül Turalı on 7.08.2026.
//

import Foundation

struct NetworkService {
    
    private let token = "Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiJiNDA4ZTUxNWQ4Mzg3ZTlhNWI0N2ZhZDkzZWQ4YWFlMiIsIm5iZiI6MTc4NjEwNTI0MC4wMiwic3ViIjoiNmE3NWNkOThmYjdjZDUwYzYwM2EwODZiIiwic2NvcGVzIjpbImFwaV9yZWFkIl0sInZlcnNpb24iOjF9.s04QgfqhsmUVZDgD-Gyyr2vgB-NDKz9iT-E-0c6sITM"
    
    
    func getMovies() async throws -> [Movie] {
        
        let endpoint = "https://api.themoviedb.org/3/movie/popular?language=en-US&page=1"
        
        guard let url = URL(string: endpoint) else {
            throw NetworkError.invalidURL
        }
        
        var request = URLRequest(url: url)
        request.setValue(token, forHTTPHeaderField: "Authorization")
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
            print("MOVIE JSON DECODE HATASI:", error)
            throw NetworkError.invalidData
        }
    }
    
    
    func getMovieDetail(id: Int) async throws -> MovieDetail {
        
        let endpoint = "https://api.themoviedb.org/3/movie/\(id)?language=en-US"
        
        guard let url = URL(string: endpoint) else {
            throw NetworkError.invalidURL
        }
        
        var request = URLRequest(url: url)
        request.setValue(token, forHTTPHeaderField: "Authorization")
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        
        let (data, response) = try await URLSession.shared.data(for: request)
        
        guard let response = response as? HTTPURLResponse,
              response.statusCode == 200 else {
            throw NetworkError.invalidResponse
        }
        
        do {
            let decoder = JSONDecoder()
            return try decoder.decode(MovieDetail.self, from: data)
            
        } catch {
            print("MOVIE DETAIL JSON HATASI:", error)
            throw NetworkError.invalidData
        }
    }
    
    
    
    func getSeries() async throws -> [Series] {
        
        let endpoint = "https://api.themoviedb.org/3/tv/popular?language=en-US&page=1"
        
        guard let url = URL(string: endpoint) else {
            throw NetworkError.invalidURL
        }
        
        var request = URLRequest(url: url)
        request.setValue(token, forHTTPHeaderField: "Authorization")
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
            print("SERIES JSON DECODE HATASI:", error)
            throw NetworkError.invalidData
        }
    }
    
    
    
    func getSeriesDetail(id: Int) async throws -> SeriesDetail {
        
        let endpoint =
        "https://api.themoviedb.org/3/tv/\(id)?language=en-US"
        
        guard let url = URL(string: endpoint) else {
            throw NetworkError.invalidURL
        }
        
        var request = URLRequest(url: url)
        
        request.setValue(token, forHTTPHeaderField: "Authorization")
        
        request.setValue( "application/json", forHTTPHeaderField: "Accept")
        
        let (data, response) = try await URLSession.shared.data(for: request)
        
        guard let response = response as? HTTPURLResponse, response.statusCode == 200 else {
            throw NetworkError.invalidResponse
        }
        
        do {
            
            let decoder = JSONDecoder()
            
            return try decoder.decode(
                SeriesDetail.self,
                from: data
            )
            
        } catch {
            
            print("SERIES DETAIL JSON HATASI:", error)
            
            throw NetworkError.invalidData
        }
    }
}

enum NetworkError: Error {
    case invalidURL
    case invalidResponse
    case invalidData
}
