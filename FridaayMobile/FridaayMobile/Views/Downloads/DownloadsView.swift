//
//  DownloadsView.swift
//  FridaayMobile
//
//  Created by Uthiramoorthy Manickam on 06/09/23.
//

import SwiftUI

struct DownloadsView: View {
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
            Image(systemName: "arrow.down.circle")
            Text("Downloads")
        }
    }
}

struct DownloadsView_Previews: PreviewProvider {
    static var previews: some View {
        DownloadsView()
    }
}
