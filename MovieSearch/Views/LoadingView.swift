//
//  LoadingView.swift
//  MovieSearch
//
//  Created by Ramunis on 03.07.2025.
//

import SwiftUI

struct LoadingView: View {
    var body: some View {
        ProgressView()
             .progressViewStyle(CircularProgressViewStyle(tint: .blue))
             .scaleEffect(2.0, anchor: .center) // Makes the spinner larger
             .onAppear {
               DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                 // Simulates a delay in content loading
                 // Perform transition to the next view here
               }
             }.padding()
    }
}

#Preview {
    LoadingView()
}
