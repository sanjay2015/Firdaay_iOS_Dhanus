//
//  NewAndHotView.swift
//  FridaayMobile
//
//  Created by Uthiramoorthy Manickam on 06/09/23.
//

import SwiftUI

struct NewAndHotView: View {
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
            Image(systemName: "square.stack.3d.down.forward")
            Text("New & Hot")
        }
    }
}

struct NewAndHotView_Previews: PreviewProvider {
    static var previews: some View {
        NewAndHotView()
    }
}
