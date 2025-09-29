//
//  HomeView.swift
//  MovieSearch
//
//  Created by Ramunis on 03.07.2025.
//

import SwiftUI

struct HomeView: View {
    
    @StateObject var vm = ViewModel()
    @State var searchItem = ""
    
    var body: some View {
        NavigationView {
            ScrollView(.vertical, showsIndicators: false) {
                
                //
                Text("Top Films")
                    .font(.title)
                    .fontWeight(.bold)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.leading)
                    .padding(.top)
                
                ScrollView(.horizontal, showsIndicators: false) {
                    VStack(spacing: 12) {
                        //
                        switch vm.loadingState {
                        case .Loading: LoadingView()
                        case .Success:
                            ForEach(vm.topFilms, id: \.imdbID) { article in
                                
                                NavigationLink(destination: DetailView( imdbid: article.imdbID)) {
                                    TopArticleView(article: article)
                                }.buttonStyle(.plain)
                                
                            }
                            
                        case .Error:
                            Text("Connection Error")
                            Button(action: {
                                vm.fetchFilms()
                                
                            }) {
                                Text("Try")
                                    .font(.title)
                            }
                        }
                        //
                        
                    }.padding(.horizontal)
                }.shadow(color: .black.opacity(0.2),radius: 10,x:5, y:8)
                //
                
            }.onAppear {
                vm.fetchFilms()
            }.searchable(text: $searchItem, prompt: "Search").onSubmit(of: .search) {
                print($searchItem)
                vm.searchFilms(query: searchItem)
                
                
                
            }
        }
        
    }
    
    #Preview {
        ContentView()
    }
}


