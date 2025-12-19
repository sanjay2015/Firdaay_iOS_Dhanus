//
//  PaymentSuccessView.swift
//  FridaayMobile
//
//  Created by Inovatrik on 12/01/24.
//

import SwiftUI

struct PaymentSuccessView: View {
    @State var isNavigateToHomeView = false
    @State var isWebviewStatus: Bool
    
    @State var getSelectedIconFromSuccess = ""
    var body: some View {
        ZStack{
            Color.black
                .ignoresSafeArea()
            VStack{
                Image(systemName: isWebviewStatus == true ? "checkmark.circle.fill" : "multiply.circle.fill")
                    .resizable()
                    .foregroundStyle(.green)
                    .frame(width: 100,height: 100)
                    .padding(.bottom,30)
                Text(isWebviewStatus == true ? "Payment Sent Successfully" : "Payment Failed")
                    .foregroundStyle(.white)
                    .font(.system(size: 24))
                    .padding(.bottom,40)
                Button(action: {
                    isNavigateToHomeView = true
                    print("Button Clicked ..!")
                }){
                    Text("Return to Home")
                        .foregroundStyle(.blue)
                        .font(.system(size: 20))
                }
                NavigationLink("",destination: LandingUIView(getSelectedIconFromSuccess,""),isActive: $isNavigateToHomeView)
            }
        }
        .navigationBarBackButtonHidden(true)
        .onAppear(){
            print("Enter payment view >>>>>")

        }
    }
}

//#Preview {
//    PaymentSuccessView(isWebviewStatus: true)
//}
