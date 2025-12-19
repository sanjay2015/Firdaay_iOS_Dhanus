//
//  GamesView.swift
//  FridaayMobile
//
//  Created by Uthiramoorthy Manickam on 06/09/23.
//





import SwiftUI

struct GamesView: View {
    var body: some View {
        ZStack {
            Color.black
                .ignoresSafeArea()
            VStack {
                Text("No Data Available")
                    .foregroundColor(.gray)
                    .font(.system(size: 20,weight: .semibold))
            }
        }
        .tabItem {
            Image(systemName: "gamecontroller.fill")
            Text("Games")
        }
    }
}

struct GamesView_Previews: PreviewProvider {
    static var previews: some View {
        GamesView()
    }
}
