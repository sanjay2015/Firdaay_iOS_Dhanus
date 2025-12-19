//
//  ErrorAlertTvView.swift
//  FridaayTv
//
//  Created by Inovatrik on 14/11/23.
//

import SwiftUI
import FridaayOttCore

struct ErrorAlertTvView: View {
    
    @Environment(\.presentationMode) var presentationMode: Binding<PresentationMode>
    @ObservedObject var getUserDefaultModel: GetUserDefaultModel = GetUserDefaultModel()
    
    var errorResponeModel:ErrorResponseModel?
    
    @State var isSignInNaviagtion = false
    
    var body: some View {
        NavigationStack{
        ZStack() {
            Color.black
                .ignoresSafeArea()
            VStack() {
//                                Image(systemName: errorResponeModel?.returnErrorType.rawValue ?? "")
                HStack {
//                    Image(systemName: "exclamationmark.triangle")
                    Image(systemName: errorResponeModel?.returnErrorType.rawValue ?? "")
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .foregroundColor(errorResponeModel?.returnErrorType == .error ?  .red : .yellow)
                        .frame(width: Constants.kWidth * 0.03,height: Constants.kHeight * 0.13)
                    //                        .padding(.bottom,30)
                        .padding(.trailing,Constants.kWidth * 0.03)
                        .padding(.leading,40)
                    VStack(alignment: .leading){
                                        Text(LocalizedStringKey(errorResponeModel!.ucErrorCodeMessage))
//                        Text("Authentication Failed")
                            .foregroundColor(.white)
                            .font(.system(size: 40))
                            .padding(.bottom,20)
                        
                                        Text(LocalizedStringKey(errorResponeModel!.ucErrorCodeDescription))
//                        Text("Please verify that you have signed up for our service, if you are a registered user then please verify the username and password.")
                            .foregroundColor(Color(ColorTheme.whiteLabel))
                            .font(.system(size: 40))
                            .lineLimit(2)
//                            .background(.blue)
                    }
                }
                .padding(.leading,Constants.kWidth * 0.06)
                .padding(.trailing,Constants.kWidth * 0.18)
                Rectangle().frame(width: Constants.kWidth * 0.8, height: 3)
                    .foregroundColor(.white)
                    .padding(.top,Constants.kHeight * 0.05)
                HStack {
                                    Text("action_error_code \(errorResponeModel?.ucErrorCode ?? "")")
//                    Text("ERROR CODE : UC40008")
                    //                                .font(.body)
                        .foregroundColor(Color(ColorTheme.whiteLabel))
                        .font(.system(size: 35))
                        .padding(.leading,Constants.kWidth * 0.06)
                    Spacer()
                    Button(){
                        print("\(getUserDefaultModel.getSignUpEmailId()) <- check condition -> \(String(describing: errorResponeModel?.ucErrorCode))")
//                        self.presentationMode.wrappedValue.dismiss()
                        if (!getUserDefaultModel.getSignUpEmailId().isEmpty && errorResponeModel?.ucErrorCode == "UC40011"){
                            isSignInNaviagtion = true
                            
                        }else{
                            presentationMode.wrappedValue.dismiss()
                        }
                    }label: {
                        Text("OK")
                            .fontWeight(.bold)
                            .padding(.horizontal, 25)
                            .padding(.vertical, 5)
                            .foregroundColor(.white)
//                            .background(.blue)
                            .cornerRadius(8)
                    }
                    .navigationDestination(isPresented: $isSignInNaviagtion, destination: {
                        SignInTvView()
                    })
                }
                .padding(.top,Constants.kHeight * 0.03)
                .padding(.trailing,Constants.kWidth * 0.06)
                Spacer()
            }
        }
    }
        .padding(.top,Constants.kHeight * 0.12)
//        .frame(width: UIScreen.main.bounds.width, height: UIScreen.main.bounds.height)
        .background(.black)
    }
}

#Preview {
    ErrorAlertTvView()
}
