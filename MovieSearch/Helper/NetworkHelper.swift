//
//  NetworkHelper.swift
//  MovieSearch
//
//  Created by Ramunis on 03.07.2025.
//

import Foundation

final class NetworkManager {
    
    static let shared = NetworkManager()
   
    private let decoder = JSONDecoder()
    
    private let BASE_URL = "https://www.omdbapi.com/"
    
    private init() {
        decoder.dateDecodingStrategy = .iso8601
    }
    
    func getFilms() async throws -> MovieResult{
        
        var urlComponents = URLComponents(string: BASE_URL)!
               urlComponents.queryItems = [
                   URLQueryItem(name: "apiKey", value: "60e447f0"),
                   URLQueryItem(name: "s", value: "green"),
                   URLQueryItem(name: "type", value: "movie")
               ]
        
        guard let url = urlComponents.url else { throw NetworkError.invalidURL }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        guard let response = response as? HTTPURLResponse, response.statusCode == 200 else { throw NetworkError.invalidResponse }
        do {
            return try decoder.decode(MovieResult.self, from: data)
        } catch {
            throw NetworkError.invalidData
        }
        
    }
    
    func getFilm(query: String) async throws -> MovieResult{
        
        var urlComponents = URLComponents(string: BASE_URL)!
               urlComponents.queryItems = [
                   URLQueryItem(name: "apiKey", value: "60e447f0"),
                   URLQueryItem(name: "s", value: query),
                   URLQueryItem(name: "type", value: "movie")
               ]
        
        guard let url = urlComponents.url else { throw NetworkError.invalidURL }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        guard let response = response as? HTTPURLResponse, response.statusCode == 200 else { throw NetworkError.invalidResponse }
        do {
            return try decoder.decode(MovieResult.self, from: data)
        } catch {
            throw NetworkError.invalidData
        }
        
    }
    
    func getFilmDetail(id: String) async throws -> MovieDetail{
        
        var urlComponents = URLComponents(string: BASE_URL)!
               urlComponents.queryItems = [
                   URLQueryItem(name: "i", value: id),
                   URLQueryItem(name: "apiKey", value: "60e447f0")
               ]
        
        guard let url = urlComponents.url else { throw NetworkError.invalidURL }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        guard let response = response as? HTTPURLResponse, response.statusCode == 200 else { throw NetworkError.invalidResponse }
        do {
            return try decoder.decode(MovieDetail.self, from: data)
        } catch {
            throw NetworkError.invalidData
        }
        
    }
    

    
}

enum NetworkError: String, Error {
    case invalidURL = "Invalid URL"
    case invalidResponse = "Invalid response from the server"
    case invalidData = "The data received from the server is invalid"
}


