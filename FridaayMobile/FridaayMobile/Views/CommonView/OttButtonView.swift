//
//  OttButtonView.swift
//  FridaayMobile
//
//  Created by Uthiramoorthy Manickam on 27/09/23.
//

import SwiftUI

struct OttButtonView: View {
    
    var buttonText:LocalizedStringKey = ""
    var buttonColor:Color = Color(ColorPalette.ottOceanBlue)
    var buttonBorderColor:Color = Color(ColorPalette.ottOceanBlue)
    var buttonTextColor:Color = .white
    var width: Double = UIScreen.main.bounds.size.width
    var height: Double = 0
    var textSize: Double = 16
    var buttonCornerRadius: Double = 8

    var onTapAction: () -> Void
    
    var body: some View {
        Button(action: onTapAction, label: {
            Text(buttonText)
                .fontWeight(.bold)
                .frame(width: width, height: height, alignment: .center)
//                        .padding(.horizontal, 100)
//                        .padding(.vertical, 12)
                .foregroundColor(buttonTextColor)
                .font(.system(size: textSize))
                .overlay(
                    RoundedRectangle(cornerRadius: buttonCornerRadius)
                        .stroke(buttonBorderColor, lineWidth: 2)
                )
        })
        .background(buttonColor)
        .cornerRadius(buttonCornerRadius)
    }
}

//struct OttButtonView_Previews: PreviewProvider {
//    var onTapAction: () -> Void
//    static var previews: some View {
//        OttButtonView(onTapAction: onTapAction()-> Void)
//    }
//}
