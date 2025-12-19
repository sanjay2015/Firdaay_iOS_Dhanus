//
//  SplashTvView.swift
//  FridaayTv
//
//  Created by Inovatrik on 20/11/23.
//

import SwiftUI
import FridaayOttCore
import Lottie

struct SplashTvView: View {
    
    @ObservedObject var getUserDefaultModel: GetUserDefaultModel = GetUserDefaultModel()
    @State var isNavigateToProfileView = false
    @State var splashScreen  = true
    
    var body: some View {
        NavigationStack{
            ZStack{
                if splashScreen {
//                    Image("splash_ott")
//                        .resizable()
//                        .aspectRatio(contentMode: .fill)
//                        .frame(width: Constants.kWidth,height: Constants.kHeight)
//                    //                .edgesIgnoringSafeArea(.all)
//                    
//                    Image("logo_ott")
//                        .resizable()
//                        .renderingMode(.original)
//                        .aspectRatio(contentMode: .fit)
//                        .frame(width: 200, height: 200, alignment: .center)
                    
                    LottieTvView(filename: "fridaay_logo")
                        .background(Color.black
                            .ignoresSafeArea())
                }
                else {
                    ContentTvView()
                }
                
            }
            
            .onAppear {
                print("Splash View on appear >>>>")
                Timer.scheduledTimer(withTimeInterval: 7.0, repeats: false) { timer in
                    if( getUserDefaultModel.getToken().isEmpty )
                    {
                        self.splashScreen = false
                    }else{
                        isNavigateToProfileView = true
                    }
                    
                    print("isNavigateToProfileView Status -> \(isNavigateToProfileView)")
                }
            }
            .navigationDestination(isPresented: $isNavigateToProfileView, destination: {
                ChooseProfileView()
            })
        }
    }
}

#Preview {
    SplashTvView()
}
