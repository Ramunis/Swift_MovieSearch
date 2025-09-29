//
//  DetailView.swift
//  MovieSearch
//
//  Created by Ramunis on 03.07.2025.
//

import SwiftUI


struct DetailView: View {
    
    @Environment(\.dismiss) private var dismiss
    
    @StateObject var vm = ViewModel()

    let imdbid: String
    
    var body: some View {
        
        ScrollView(.vertical, showsIndicators: false) {

                
            if (vm.loading==true) {
                LoadingView()
            }
            else {
                //
                GeometryReader {reader in
                    if let imageURL = URL(string: vm.movieItem!.poster) { AsyncImage(url: imageURL) {phase in
                        if let image = phase.image {
                            image
                                .resizable()
                                .scaledToFill()
                                .frame(height: 150)
                                .cornerRadius(10)
                        } else {
                            //
                            ZStack {
                                Rectangle()
                                    .frame(height:150)
                                    .foregroundStyle(.secondary)
                                    .opacity(0.3)
                                    .cornerRadius(10)
                                
                                Image(systemName: "photo").resizable()
                                    .foregroundStyle(.secondary)
                                    .scaledToFit()
                                    .frame(height:50)
                            }
                            //
                        }
                    }
                    }
                    //
                }.frame(height: 180)
                //
                VStack(alignment: .leading, spacing: 10) {
                    Text("Title: "+vm.movieItem!.title).fontWeight(.heavy)
                    Text("Year: "+vm.movieItem!.year)
                    Text("Rated: "+vm.movieItem!.rated)
                    Text("Released: "+vm.movieItem!.released)
                    Text("Runtime: "+vm.movieItem!.runtime)
                    
                    Text("Genre: "+vm.movieItem!.genre)
                    
                    Text("Director: "+vm.movieItem!.director)
                    
                    Text("Writer: "+vm.movieItem!.writer)
                    
                    Text("Actors: "+vm.movieItem!.actors)
                    Text("Description: "+vm.movieItem!.plot)
                    Text("Language: "+vm.movieItem!.language)
                    Text("Country: "+vm.movieItem!.country)
                    Text("Awards: "+vm.movieItem!.awards)
                    Text("Score: "+vm.movieItem!.metascore)
                    Text("Type: "+vm.movieItem!.type)
                    Text("DVD: "+vm.movieItem!.dvd)
                    Text("Box Office: "+vm.movieItem!.boxOffice)
                    Text("Website: "+vm.movieItem!.website)
                    
                   

                }.padding(.horizontal)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(.background)
                .background(GradientAvatarView())
                
                //
                //
                ScrollView(.horizontal, showsIndicators: false) {
                                  HStack(spacing: 12) {
                                      //
                                      ForEach(vm.movieItem!.ratings, id: \.self) { item in
                                                  BottomArticleView(article: item)
                                          }
                                      //
                                     
                                  }.padding(.horizontal)
                              }.shadow(color: .black.opacity(0.2),radius: 10,x:5, y:8)
                              //
                //
            }
          
        }
        .ignoresSafeArea()
        .onAppear {
        vm.getFilm(imdbid: imdbid)
    }
    }
}


struct GradientAvatarView: View {
    var body: some View {
        GeometryReader { _ in
            LinearGradient(
                colors: [Color(UIColor.systemBackground), .clear],
                startPoint: .bottom,
                endPoint: .top
            )
            .frame(height:SizeConstants.avatarHeihgt/4)
            .offset(y: -SizeConstants.avatarHeihgt/4)
        }
    }
}

struct SizeConstants {
    static var avatarHeihgt: CGFloat {
        UIScreen.main.bounds.height / 2
    }
    
    static var screenWidth: CGFloat {
        UIScreen.main.bounds.width
    }
}







