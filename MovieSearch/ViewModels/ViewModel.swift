//
//  ViewModel.swift
//  MovieSearch
//
//  Created by Ramunis on 03.07.2025.
//

import Foundation

enum LoadingState{
    case Success
    case Loading
    case Error
}

@MainActor
final class ViewModel: ObservableObject {
    
    @Published var loadingState: LoadingState = LoadingState.Loading
    @Published var topFilms: [Movie] = []
    
    @Published var loading: Bool = true
    @Published var movieItem: MovieDetail?

    //init() {
    
    //}
    
    func fetchFilms() {
        Task {
            loadingState = LoadingState.Loading
            do {
                let articles = try await NetworkManager.shared.getFilms()
                topFilms = articles.Search
                loadingState = LoadingState.Success
            } catch {
                if let error = error as? NetworkError {
                    print(error)
                    loadingState = LoadingState.Error
                }
            }
        }
    }
    
    func searchFilms(query: String) {
        Task {
            loadingState = LoadingState.Loading
            do {
                let articles = try await NetworkManager.shared.getFilm(query: query)
                topFilms = articles.Search
                loadingState = LoadingState.Success
            } catch {
                if let error = error as? NetworkError {
                    print(error)
                    loadingState = LoadingState.Error
                }
            }
        }
    }
    
    func getFilm(imdbid: String) {
        Task {
           loading = true
            do {
                movieItem = try await NetworkManager.shared.getFilmDetail(id: imdbid)
                loading = false
                
            } catch {
                if let error = error as? NetworkError {
                    print(error)
                }
            }
        }
    }

}
