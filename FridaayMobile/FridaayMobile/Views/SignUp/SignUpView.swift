//
//  login_ui.swift
//  MissionOTT
//
//  Created by InovatrikPc on 18/08/23.
//

import SwiftUI
import SimpleToast
import FridaayOttCore


struct EmailTextFieldSignUp: View {
    var placeholder: Text
    @Binding var text: String
    
    var editingChanged: (Bool)->() = { text in
        
    }
    var commit: ()->() = { }
    
    var body: some View {
        ZStack(alignment: .leading) {
            if text.isEmpty { placeholder }
            TextField("", text: $text, onEditingChanged: editingChanged, onCommit: commit)
                .padding(.leading,0)
                .textCase(.lowercase)
                .autocapitalization(.none)
        }.padding(.leading,0)
    }
    
}
struct SignUpView: View {
    
    
    @ObservedObject var signUpViewModel: SignUpViewModel = SignUpViewModel()
    @State var isSiginNavigation = false
    @State var isEmailEdit = false
    @Environment(\.horizontalSizeClass) var horizontalSizeClass
    
    var body: some View {
        if UIDevice.current.userInterfaceIdiom == .pad {
            GeometryReader { geometry in
            ZStack(alignment: .top) {
                Color.black
                    .ignoresSafeArea()
                
                VStack() {
                    
                    HStack{
                        
                        
                        Image("logo_text_ott")
                            .resizable()
                            .renderingMode(.none)
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 120, height: 80, alignment: .center)
                    }
                    
                    
                    Text("action_watch")
                        .foregroundColor(Color(ColorTheme.whiteLabel))
                        .fontWeight(.none)
                        .font(.system(size: 28))
                        .padding(.top, 30)
                    
                    
                    
                    
                    Text("action_email_sign_in")
                        .foregroundColor(Color(ColorPalette.ott_palette_grey_500))
                        .fontWeight(.bold)
                        .font(.system(size: 18))
                        .padding(.top, 15)
                        .padding(.bottom, 10)
                        .multilineTextAlignment(.center)
                    
                    
                    
                    EmailTextFieldSignUp(
                        placeholder: Text("action_email_hint").foregroundColor(Color(ColorPalette.ott_palette_grey_500)),
                        text: $signUpViewModel.emailId,
                        editingChanged: {
                            edit in
                            isEmailEdit = edit
                        }
                    ).padding(.all, 10)
                        .frame(width: UIScreen.main.bounds.size.width - 40, height: 60, alignment: .leading)
                        .textFieldStyle(.plain)
                        .background(LinearGradient(
                            colors: [Color(ColorPalette.textfield_gradient_start), Color(ColorPalette.textfield_gradient_end)],
                            startPoint: .leading,
                            endPoint: .trailing
                        ))
                        .overlay(
                            RoundedRectangle(cornerRadius: 5)
                                .stroke(isEmailEdit == true ? Color(ColorPalette.ottOceanBlue) : .clear, lineWidth: 5)
                        )
                        .textContentType(.emailAddress)
                        .cornerRadius(5)
                        .multilineTextAlignment(.leading)
                        .padding(.top, 15)
                        .padding(.bottom, 10)
                        .foregroundColor(.white)
                    
                    OttButtonView(
                        buttonText: LocalizedStringKey("action_getting_started_button"),
                        buttonColor: (signUpViewModel.signUpValidView() != nil)  ?                                 Color(ColorPalette.ott_palette_grey_600)
                        : Color(ColorPalette.ottOceanBlue),
                        buttonBorderColor: (signUpViewModel.signUpValidView() != nil)  ?                                 Color(ColorPalette.ott_palette_grey_600)
                        : Color(ColorPalette.ottOceanBlue),
                        buttonTextColor: .white,
                        width: Constants.kWidth * 0.96,
                        height: Constants.kHeight * 0.05,
                        textSize: 20,
                        onTapAction: {
                            if let errorMessage = signUpViewModel.signUpValidView() {
                                print(errorMessage)
                                return
                            }
                            
                            // Call login API her
                            if (signUpViewModel != nil){
                                print("SignUp viewModel Not Null ")
                                
                                signUpViewModel.callPerformSignUp(viewCallBack: {status in
                                    printLog("Sign up status -> \(status)")
                                },viewErrorCallBack:{
                                    errorResonse in
                                    print(" SignUp eroor values \(errorResonse)")
                                })
                                
                            }
                        }
                    )
                    
                    NavigationLink("", destination: OtpVerifyView(emailAddress: signUpViewModel.emailId, getStatusFromSignUp: signUpViewModel.saveStatusCode),isActive: $signUpViewModel.isSignUpNavigation)
                    
                    // SignIn Navigation Text Button
                    SignInTextButton(isSiginNavigation: $isSiginNavigation)
                    Text("signup_note")
                        .foregroundColor(Color(ColorPalette.ott_palette_grey_500))
                        .fontWeight(.bold)
                        .font(.system(size: 18))
                        .padding(.top, 15)
                        .padding(.bottom, 10)
                        .padding(.leading, 10)
                        .padding(.trailing, 10)
                        .multilineTextAlignment(.center)
                    NavigationLink("", destination: LoginView(),isActive: $isSiginNavigation)
                }
//                if(signUpViewModel.isShowLoaderView) {
//                    ProgressViewLoader()
//                }
                
            }
        }
    //         .navigationBarTitle("")
             .navigationBarBackButtonHidden(false)
             .foregroundColor(.yellow)

            
        }else if horizontalSizeClass == .compact {
            ZStack(alignment: .top) {
                Color.black
                    .ignoresSafeArea()
                
                VStack() {
                    
                    HStack{
                        
                        
                        Image("logo_text_ott")
                            .resizable()
                            .renderingMode(.none)
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 120, height: 80, alignment: .center)
                    }
                    
                    
                        Text("action_watch")
                            .foregroundColor(Color(ColorTheme.whiteLabel))
                            .fontWeight(.none)
                            .font(.system(size: 24))
                          .padding(.top, 20)
                    
                    
                    
                    
                    Text("action_email_sign_in")
                        .foregroundColor(Color(ColorPalette.ott_palette_grey_500))
                        .fontWeight(.bold)
                        .font(.system(size: 14))
                        .padding(.top, 15)
                        .padding(.bottom, 10)
                        .multilineTextAlignment(.center)
                    
                    
                    
                    EmailTextFieldSignUp(
                        placeholder: Text("action_email_hint").foregroundColor(Color(ColorPalette.ott_palette_grey_500)),
                        text: $signUpViewModel.emailId,
                        editingChanged: {
                            edit in
                            isEmailEdit = edit
                        }
                    ).padding(.all, 10)
                        .frame(width: UIScreen.main.bounds.size.width - 40, height: 50, alignment: .leading)
                        .textFieldStyle(.plain)
                        .background(LinearGradient(
                            colors: [Color(ColorPalette.textfield_gradient_start), Color(ColorPalette.textfield_gradient_end)],
                            startPoint: .leading,
                            endPoint: .trailing
                        ))
                        .overlay(
                            RoundedRectangle(cornerRadius: 5)
                                .stroke(isEmailEdit == true ? Color(ColorPalette.ottOceanBlue) : .clear, lineWidth: 5)
                        )
                        .textContentType(.emailAddress)
                        .cornerRadius(5)
                        .multilineTextAlignment(.leading)
                        .padding(.top, 15)
                        .padding(.bottom, 10)
                        .foregroundColor(.white)
                    
                    OttButtonView(
                        buttonText: LocalizedStringKey("action_getting_started_button"),
                        buttonColor: (signUpViewModel.signUpValidView() != nil)  ?                                 Color(ColorPalette.ott_palette_grey_600)
                        : Color(ColorPalette.ottOceanBlue),
                        buttonBorderColor: (signUpViewModel.signUpValidView() != nil)  ?                                 Color(ColorPalette.ott_palette_grey_600)
                        : Color(ColorPalette.ottOceanBlue),
                        buttonTextColor: .white,
                        width: Constants.kWidth * 0.90,
                        height: Constants.kHeight * 0.06,
                        onTapAction: {
                            if let errorMessage = signUpViewModel.signUpValidView() {
                                print(errorMessage)
                                return
                            }
                            
                            // Call login API her
                            if (signUpViewModel != nil){
                                print("SignUp viewModel Not Null ")
                                
                                signUpViewModel.callPerformSignUp(viewCallBack: {status in
                                    printLog("Sign up status -> \(status)")
                                    signUpViewModel.saveStatusCode = status
                                    printLog("Sign up status -> \(signUpViewModel.saveStatusCode)")
                                },viewErrorCallBack:{
                                    errorResonse in
                                    print(" SignUp eroor values \(errorResonse)")
                                })
                                
                            }
                        }
                    )
                    
                    NavigationLink("", destination: OtpVerifyView(emailAddress: signUpViewModel.emailId,getStatusFromSignUp: signUpViewModel.saveStatusCode),isActive: $signUpViewModel.isSignUpNavigation)
                    
                    // SignIn Navigation Text Button
                    SignInTextButton(isSiginNavigation: $isSiginNavigation)
                    Text("signup_note")
                        .foregroundColor(Color(ColorPalette.ott_palette_grey_500))
                        .fontWeight(.bold)
                        .font(.system(size: 14))
                        .padding(.top, 15)
                        .padding(.bottom, 10)
                        .padding(.leading, 10)
                        .padding(.trailing, 10)
                        .multilineTextAlignment(.center)
                    NavigationLink("", destination: LoginView(),isActive: $isSiginNavigation)
                }
//                if(signUpViewModel.isShowLoaderView) {
//                    ProgressViewLoader()
//                }
                
            }
    //         .navigationBarTitle("")
             .navigationBarBackButtonHidden(false)
             .foregroundColor(.yellow)
        }
    }
    
}

struct signUpView: PreviewProvider {
    static var previews: some View {
        SignUpView()
    }
}

struct SignInTextButton: View {
    @Binding var isSiginNavigation : Bool
    @Environment(\.horizontalSizeClass) var horizontalSizeClass
    var body: some View {
        if UIDevice.current.userInterfaceIdiom == .pad {
            Button(action: {
                isSiginNavigation =  true
            }){
                Text("action_already_member_and_sign_in")
                    .foregroundColor(Color(ColorPalette.ott_palette_grey_500))
                    .fontWeight(.bold)
                    .font(.system(size: 20))
                    .padding(.top, 20)
                    .padding(.bottom, 10)
                    .multilineTextAlignment(.center)
            }
        }else if horizontalSizeClass == .compact {
            Button(action: {
                isSiginNavigation =  true
            }){
                Text("action_already_member_and_sign_in")
                    .foregroundColor(Color(ColorPalette.ott_palette_grey_500))
                    .fontWeight(.bold)
                    .font(.system(size: 14))
                    .padding(.top, 5)
                    .padding(.bottom, 10)
                    .multilineTextAlignment(.center)
            }
        }
    }
}
