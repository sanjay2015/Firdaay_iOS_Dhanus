//
//  PaymentAlertDialog.swift
//  FridaayMobile
//
//  Created by Inovatrik on 02/05/24.
//

import Foundation
import SwiftUI
import FridaayOttCore
struct PaymentAlertDialog:View{
    var passitiveButtonAction: (() -> ())
    var negativeButtonAction: (() -> ())
    let dialogWidth = UIScreen.main.bounds.width * 0.80
    let width = UIScreen.main.bounds.width * 0.70
    var body: some View {
      //  GeometryReader { geometry in
           
        ZStack{
            Color.black.opacity(0.75)
                .edgesIgnoringSafeArea(.all)
            
            VStack(spacing: 0) {
                VStack(spacing: 0) {
                    Image(systemName: "xmark")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .foregroundColor(.black.opacity(0.60))
                        .frame(width: 15.0,height: 15.0,alignment: .trailing)
                        .padding(.bottom,5)
                        .padding(.top, 10)
                        .onTapGesture {
                            negativeButtonAction()
                        }
                }.frame(width: width , height: nil,alignment: .trailing)
                    
                
                
                Image(systemName: "exclamationmark.triangle.fill")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .foregroundColor(.yellow)
                    .frame(width: 50.0,height: 50.0)
                    .padding(.bottom,10)
                   
                
//                Text("update_your_payment_information")
//                              .font(.system(size: 20, weight: .bold))
//                              .foregroundColor(.black)
//                              .multilineTextAlignment(.leading)
//                              .frame(width: width , height: nil, alignment: .leading)
//                              .padding(.top, 0)
//                              .padding(.bottom, 15)
//                              .padding(.horizontal, 16)
                Text("FRIDAAY billing through Apple is no longer available for new or rejoining members.")
                              .font(.system(size: 20, weight: .regular))
                              .foregroundColor(.black)
                              .multilineTextAlignment(.leading)
                              .frame(width: width , height: nil, alignment: .leading)
                              .padding(.top, 0)
                              .padding(.bottom, 15)
                              .padding(.horizontal, 16)
               
                
                Button(action: passitiveButtonAction ?? {}, label: {
                    Text("Update")
                        .fontWeight(.bold)
                        .frame(width:width , height: nil, alignment: .center)
        //                        .padding(.horizontal, 100)
                                .padding(.vertical, 8)
                        .foregroundColor( Color(ColorPalette.white))
                        .font(.system(size: 16))
                        .overlay(
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(Color(ColorPalette.red).opacity(0.95), lineWidth: 2)
                        )
                })
                .background(Color(ColorPalette.red))
                .cornerRadius(8)
            
                Text("Not Now")
                              .font(.system(size: 13, weight: .semibold))
                              .foregroundColor(.black)
                              .multilineTextAlignment(.leading)
                            
                              .padding(.top, 15)
                              .padding(.bottom, 20)
                              .padding(.horizontal, 16)
                              .onTapGesture {
                                 negativeButtonAction()
                              }
                
    
            }.frame(width: dialogWidth,height: nil)
                .background(
                    Color.white
                )
                .cornerRadius(14)
            
        }
        //}
    }
}
struct PaymentAlertDialog_Previews: PreviewProvider {
    static var previews: some View {
        PaymentAlertDialog(passitiveButtonAction: {},negativeButtonAction: {})
    }
}
