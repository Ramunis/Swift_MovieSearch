//
//  TopArticleView.swift
//  MovieSearch
//
//  Created by Ramunis on 03.07.2025.
//

import SwiftUI

struct TopArticleView: View {
    
    let article: Movie
    
    var body: some View {
        VStack{
            
            //
            //
            if let imageURL = URL(string: article.Poster) { AsyncImage(url: imageURL) {phase in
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
            //
            
            
            VStack(alignment: .leading) {
                Text(article.Title).fontWeight(.heavy)
                Spacer()
                Text(article._Type).fontWeight(.light)
                Spacer()
                Text(article.Year)
            }.frame(maxWidth: .infinity, alignment: .leading)
        }
        .frame(width: 340, height: 260, alignment: .center)
        .padding(10)
        .background(.background)
        .cornerRadius(10)
    }
}
