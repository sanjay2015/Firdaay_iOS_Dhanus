//
//  OttButtonTvView.swift
//  FridaayTv
//
//  Created by Inovatrik on 14/02/24.
//

import SwiftUI

struct OttButtonTvView: View {
    
    var buttonText:LocalizedStringKey = ""
    var buttonColor:Color = Color(ColorPalette.ottOceanBlue)
    var buttonBorderColor:Color = Color(ColorPalette.ottOceanBlue)
    var buttonTextColor:Color = .white
    var width: Double = UIScreen.main.bounds.size.width
    var height: Double = 0

    var onTapAction: () -> Void
    
    var body: some View {
        Button(action: onTapAction, label: {
            Text(buttonText)
                .fontWeight(.bold)
                .frame(width: width, height: height, alignment: .center)
//                        .padding(.horizontal, 100)
//                        .padding(.vertical, 12)
                .foregroundColor(buttonTextColor)
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(buttonBorderColor, lineWidth: 2)
                )
        })
        .background(buttonColor)
        .cornerRadius(8)
    }
}

#Preview {
    OttButtonTvView(onTapAction: {})
}
