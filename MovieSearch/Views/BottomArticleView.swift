//
//  BottomArticleView.swift
//  MovieSearch
//
//  Created by Ramunis on 03.07.2025.
//

import SwiftUI

struct BottomArticleView: View {
    
    let article: Rating
    
    var body: some View {
        VStack {
            //
            
            
            VStack(alignment: .leading) {
                Text("Source: "+article.source).fontWeight(.heavy)
                Spacer()
                Text("Value: "+article.value)
            }
            
        }
        
        .frame(width: 120, height: 240)
        .padding(10)
        .background(.background)
        .cornerRadius(10)
    }
}
