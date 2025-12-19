//
//  ShimmerView.swift
//  FridaayMobile
//
//  Created by Uthiramoorthy Manickam on 15/09/23.
//

import SwiftUI
import FridaayOttCore

struct ShimmerViewTest: View {
    var body: some View {
        LinearGradient(gradient: Gradient(colors: [.clear, .gray, .clear]), startPoint: .topLeading, endPoint: .topTrailing)
            .frame(width: Constants.kWidth * 0.5, height: Constants.kHeight * 0.5) // Adjust the frame size to match your image size
            .cornerRadius(15) // Optionally, round the corners to match your image
            .mask(Rectangle().fill(LinearGradient(gradient: Gradient(colors: [.clear, .white, .clear]), startPoint: .leading, endPoint: .trailing)))
            .overlay(
                RoundedRectangle(cornerRadius: 15)
                    .stroke(Color.white.opacity(0.8), lineWidth: 1)
            )
            .overlay(
                Rectangle()
                    .fill(Color.white.opacity(0.6))
                    .frame(width: 150, height: 150)
                    .rotationEffect(.degrees(-45))
                    .offset(x: -150)
                    .blendMode(.destinationOut)
                    .opacity(0.5)
            )
            .onAppear {
                withAnimation(Animation.linear(duration: 3.0).repeatForever(autoreverses: false)) {
                    // This animation block creates the shimmer effect
                }
            }
    }
}

struct ShimmerView_Previews: PreviewProvider {
    static var previews: some View {
        ShimmerViewTest()
    }
}
