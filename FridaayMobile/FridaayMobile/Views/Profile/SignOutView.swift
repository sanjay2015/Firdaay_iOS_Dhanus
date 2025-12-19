//
//  SignOutView.swift
//  FridaayMobile
//
//  Created by Inovatrik on 16/12/23.
//

import SwiftUI
import FridaayOttCore

struct SignOutView: View {
    //    @Environment(\.dismiss) var dismiss
    @Environment(\.presentationMode) var presentationMode
    @State var isConfirmSignOut = false
    @StateObject var getUserDefaultModel: GetUserDefaultModel = GetUserDefaultModel()
    @Environment(\.horizontalSizeClass) var horizontalSizeClass
    @StateObject var signOutViewModel: SignOutViewModel = SignOutViewModel()
    
    var body: some View {
        if UIDevice.current.userInterfaceIdiom == .pad {
            ZStack() {
                VStack() {
                    Image(systemName: "info.circle")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .foregroundColor(.green)
                        .frame(width: 54.0,height: 54.0)
                        .padding(.bottom,10)
                    
                    
                    Text("action_sign_out")
                        .foregroundColor(Color(ColorPalette.ottOceanBlue))
                        .fontWeight(.bold)
                        .font(.system(size: 28))
                        .lineLimit(2)
                        .multilineTextAlignment(.center)
                        .padding(.bottom,20)
                        .padding(.leading,20)
                        .padding(.trailing,20)
                        .padding(.top,30)
                    
                    Text("action_sign_out_confirmation")
                        .foregroundColor(Color(ColorTheme.whiteLabel))
                    //                    .fontWeight(.bold)
                        .font(.system(size: 22))
                        .padding(.leading,5)
                        .padding(.trailing,5)
                        .padding(.bottom,20)
                        .multilineTextAlignment(.leading)
                        .lineLimit(3)
                        .overlay(
                            VStack {
                                Spacer()
                                Rectangle().frame(width: UIScreen.main.bounds.size.width -  40, height: 2)
                                    .foregroundColor(.white)
                                
                            }
                        ).padding(.bottom,20)
                    
                    
                    HStack() {
                        Spacer()
                        Button(){
                            presentationMode.wrappedValue.dismiss()
                        }label: {
                            Text("action_cancel")
                                .fontWeight(.bold)
                                .font(.system(size: 20))
                                .padding(.horizontal, Constants.kWidth * 0.05)
                                .padding(.vertical, 22)
                                .foregroundColor(.white)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 8)
                                        .stroke(Color.white, lineWidth: 2)
                                )
                                .padding(.trailing)
                        }
                        NavigationLink("", destination: LoginView(), isActive: $isConfirmSignOut)
                    }
                    
                    OttButtonView(
                        buttonText: LocalizedStringKey("action_confirm"),
                        buttonColor: Color(ColorPalette.ottOceanBlue),
                        buttonBorderColor: Color(ColorPalette.ottOceanBlue),
                        buttonTextColor: .white,
                        width: Constants.kWidth * 0.30,
                        height: Constants.kHeight * 0.05,
                        onTapAction: {
                            signOutViewModel.callSignOut(viewCallBack: {
                                getUserDefaultModel.removeSessionInfo()
                                printLog("Success Callback signout")
                            }, viewErrorCallBack: {
                                errorResponse in
                                printLog("Error Callback signout -> \(errorResponse)")
                            })
                            isConfirmSignOut = true
                        }
                    )
                    
                }
                
            }
            .padding(.top,Constants.kHeight * 0.20)
            .frame(width: UIScreen.main.bounds.width, height: UIScreen.main.bounds.height)
            .background(.black)
            .navigationBarBackButtonHidden(true)
            .onAppear(){
                print("ENTERED IPAD SIGN OUT VIEW ...!")
            }
        }else if horizontalSizeClass == .compact{
            ZStack() {
                VStack() {
                    Image(systemName: "info.circle")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .foregroundColor(.green)
                        .frame(width: 48.0,height: 48.0)
                        .padding(.bottom,10)
                    
                    
                    Text("action_sign_out")
                        .foregroundColor(Color(ColorPalette.ottOceanBlue))
                        .fontWeight(.bold)
                        .font(.system(size: 24))
                        .lineLimit(2)
                        .multilineTextAlignment(.center)
                        .padding(.bottom,20)
                        .padding(.leading,20)
                        .padding(.trailing,20)
                        .padding(.top,30)
                    
                    Text("action_sign_out_confirmation")
                        .foregroundColor(Color(ColorTheme.whiteLabel))
                        .fontWeight(.bold)
                        .font(.system(size: 18))
                        .padding(.leading,5)
                        .padding(.trailing,5)
                        .padding(.bottom,20)
                        .multilineTextAlignment(.leading)
                        .lineLimit(3)
                        .overlay(
                            VStack {
                                Spacer()
                                Rectangle().frame(width: UIScreen.main.bounds.size.width -  40, height: 2)
                                    .foregroundColor(.white)
                                
                            }
                        ).padding(.bottom,20)
                    
                    
                    HStack() {
                        Button(){
                            presentationMode.wrappedValue.dismiss()
                        }label: {
                            Text("action_cancel")
                                .fontWeight(.bold)
                                .font(.system(size: 14))
                                .padding(.horizontal, 20)
                                .padding(.vertical, 14)
                                .foregroundColor(.white)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 8)
                                        .stroke(Color.white, lineWidth: 2)
                                )
                                .padding(.trailing)
                        }
                        
                        OttButtonView(
                            buttonText: LocalizedStringKey("action_confirm"),
                            buttonColor: Color(ColorPalette.ottOceanBlue),
                            buttonBorderColor: Color(ColorPalette.ottOceanBlue),
                            buttonTextColor: .white,
                            width: Constants.kWidth * 0.30,
                            height: Constants.kHeight * 0.05,
                            onTapAction: {
                                getUserDefaultModel.removeSessionInfo()
                                isConfirmSignOut = true
                            }
                        )
                        
                        NavigationLink("", destination: LoginView(), isActive: $isConfirmSignOut)
                    }
                    
                    Spacer()
                    
                }
                
            }
            .padding(.top,Constants.kHeight * 0.20)
            .frame(width: UIScreen.main.bounds.width, height: UIScreen.main.bounds.height)
            .background(.black)
            .navigationBarBackButtonHidden(true)
            .onAppear(){
                print("ENTERED IPHONE SIGN OUT VIEW ...!")
            }
        }
    }
}


//#Preview {
//    SignOutView()
//}
