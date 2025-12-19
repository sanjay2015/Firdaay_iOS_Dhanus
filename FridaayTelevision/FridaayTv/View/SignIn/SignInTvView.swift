//
//  SignInTvView.swift
//  FridaayTv
//
//  Created by Inovatrik on 03/11/23.
//

import SwiftUI
import FridaayOttCore

struct EmailTextField: View {
    var placeholder: Text
    @Binding var text: String
    @ObservedObject var loginViewModel: SignInViewModel
    
    
    var editingChanged: (Bool)->() = { text in
        
    }
    var commit: ()->() = { }
    
    var body: some View {
        ZStack(alignment: .leading) {
            if text.isEmpty { placeholder }
            TextField("", text: $text, onEditingChanged: editingChanged, onCommit: commit).padding(.leading,0)
                .textCase(.lowercase)
                .autocapitalization(.none)
        }.padding(.leading,0)
    }
    
}

struct EmailTextFieldStyle: TextFieldStyle {
    @Binding var focused: Bool
    func _body(configuration: TextField<Self._Label>) -> some View {
        configuration
            .frame(width: UIScreen.main.bounds.size.width - 40,height: 48)
            .background(
                RoundedRectangle(cornerRadius: 5)
                    .stroke(focused ? Color.white : Color.clear, lineWidth: 1.5)
                    .padding(.leading,-9.0)
                    .padding(.trailing,11.5)
                    .textCase(.lowercase)
            )
    }
}

struct SignInTvView: View {
    @State var isEditing = false
    @State var isSecure: Bool = true
    @State var placeholder = "Password"
    @StateObject var loginViewModel: SignInViewModel = SignInViewModel()
    @ObservedObject var getUserDefaultModel: GetUserDefaultModel = GetUserDefaultModel()
    @State private var isShowToast = false
    @FocusState private var isFocusTextfield: Bool
    @State private var showToast: Bool = false
    
    var body: some View {
        NavigationStack{
            ZStack{
                Color.black
                    .ignoresSafeArea()
                HStack {
                    VStack(alignment: .leading) {
                        Text("Sign In")
                            .foregroundColor(.white)
                            .font(.system(size: 25,weight: .medium))
                            .padding(.bottom,10)
                        Text(LocalizedStringKey("fridaay_motto"))
                            .foregroundColor(.white)
                            .font(.system(size: 35,weight: .medium))
                        
                        Spacer()
                        Button(action: {
//                            isShowToast.toggle()
                            showToast = true
                                           // Hide the toast after a short delay
                                           DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                                               showToast = false
                                           }
                        }){
                            Text("Forgot Password")
                                .foregroundColor(Color(ColorPalette.ott_palette_grey_500))
                                .font(.system(size: 30,weight: .medium))
                        }
                        .buttonStyle(PlainButtonStyle())
                        .padding(.bottom,50)
                        .toast(isPresented: $showToast, message: "Coming Soon")
                    }
                    .focusSection()
                    Spacer()
                        VStack(alignment: .trailing){
                                Image("text_logo")
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .frame(width: 150,height: 100)
                            Spacer()
                            VStack{
                                TextField("Email/Phone", text: $loginViewModel.emailId)
                                    .frame(width: Constants.kWidth*0.30, height: 80)
                                    .background(LinearGradient(
                                        colors: [Color(ColorPalette.textfield_gradient_start), Color(ColorPalette.textfield_gradient_end)],
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    ))
                                    .cornerRadius(10.0)
                                    .textContentType(.emailAddress)
                                    .focused($isFocusTextfield)
                                
//                                    .textCase(.lowercase)
                                
                                //                    SecureField("Full name", text: $loginViewModel.passwordStr)
                                //                        .frame(width: Constants.kWidth*0.30, height: 80)
                                //                        .background(LinearGradient(
                                //                            colors: [Color(ColorPalette.textfield_gradient_start), Color(ColorPalette.textfield_gradient_end)],
                                //                            startPoint: .leading,
                                //                            endPoint: .trailing
                                //                        ))
                                //                        .cornerRadius(10.0)
                                
                                //                    EmailTextField(
                                //                        placeholder: Text("Email/Phone").foregroundColor(Color(ColorPalette.ott_palette_grey_500)),
                                //                        text: $loginViewModel.emailId,loginViewModel: loginViewModel, editingChanged: { edit in
                                //
                                //                            self.isEditing  = edit
                                //                        }
                                //                    ).padding(.leading,10)
                                //
                                //                        .frame(width: Constants.kWidth*0.30, height: 80, alignment: .leading)
                                //                        .background(LinearGradient(
                                //                            colors: [Color(ColorPalette.textfield_gradient_start), Color(ColorPalette.textfield_gradient_end)],
                                //                            startPoint: .leading,
                                //                            endPoint: .trailing
                                //                        ))
                                //
                                //                        .textContentType(.emailAddress)
                                //                        .cornerRadius(5)
                                //                        .multilineTextAlignment(.leading)
                                //                        .padding(.top, 15)
                                //                        .padding(.bottom, 10)
                                //                        .foregroundColor(.white)
                                //                    .textFieldStyle(EmailTextFieldStyle(focused: $isEditing))
                                //
                                ZStack(alignment: .trailing) {
                                    Group{
                                        
                                        if self.isSecure {
                                            ZStack(alignment: .leading){
                                                if loginViewModel.passwordStr.isEmpty {
                                                    Text(LocalizedStringKey(self.placeholder)).foregroundColor(Color(ColorPalette.ott_palette_grey_500))
                                                }
                                                SecureField("Password", text: $loginViewModel.passwordStr)
                                                    .frame(width: Constants.kWidth*0.30, height: 80)
                                                    .background(LinearGradient(
                                                        colors: [Color(ColorPalette.textfield_gradient_start), Color(ColorPalette.textfield_gradient_end)],
                                                        startPoint: .leading,
                                                        endPoint: .trailing
                                                    ))
                                                    .cornerRadius(10.0)
                                            }
                                        } else {
                                            TextField(self.placeholder, text: $loginViewModel.passwordStr)
                                        }
                                    }
                                    Button {
                                        self.isSecure.toggle()
                                    } label: {
                                        Image(systemName: isSecure ? "eye.slash" : "eye")
                                    }
                                    .focusSection()
                                }.padding(.all, 10)
                                    .frame(width: Constants.kWidth*0.30, height: 80, alignment: .center)
                                    .textFieldStyle(.plain)
                                
                                    .background(LinearGradient(
                                        colors: [Color(ColorPalette.textfield_gradient_start), Color(ColorPalette.textfield_gradient_end)],
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    ))
                                    .textContentType(.password)
                                    .cornerRadius(5)
                                    .multilineTextAlignment(.leading)
                                    .foregroundColor(.white)
                            }
                            .padding(.trailing,10)
                            
                            Button(action:{
                                print("Simulator width >>>> \(UIScreen.main.bounds.size.width)")
                                print("Email >>> \(loginViewModel.emailId) password >> \(loginViewModel.passwordStr)")
                                // Show error message here
                                if let errorMessage = loginViewModel.loginValidation() {
                                    print(errorMessage)
                                    return
                                }
                                
                                // Call login API her
                                loginViewModel.callPerformLogin(viewCallBack: {},viewErrorCallBack:{
                                    errorResonse in
                                    print(" error values \(errorResonse)")
                                })
                                
                                if (!getUserDefaultModel.getSignUpEmailId().isEmpty){
                                    getUserDefaultModel.removeSignUpEmailId()
                                }
                                
                            }){
                                Text("Sign In")
                                    .foregroundColor(.black.opacity(0.5))
                                    .font(.system(size: 30,weight: .semibold))
//                                    .frame(width: UIScreen.main.bounds.size.width * 0.12, height: 35, alignment: .center)
                            }
                            .frame(width: 200,height: 60)
                            .background((loginViewModel.loginValidation() != nil)  ?                                 Color(ColorPalette.ott_palette_grey_600)
                                        : Color(ColorPalette.ottOceanBlue))
                            .buttonStyle(PlainButtonStyle())
                            .cornerRadius(10)
                            .padding(.trailing,10)
                            .padding(.top,20)
                            .navigationDestination(isPresented: $loginViewModel.isSignInNavigation){
                                if(loginViewModel.isSignInNavigation){
                                    ChooseProfileView()
                                }
                            }
                           Spacer()
                                Button(action: {}){
                                    Text("Need help signing in? Visit\nhttps://help.fridaay.com")
                                        .foregroundColor(Color(ColorPalette.ott_palette_grey_500))
                                        .font(.system(size: 30,weight: .medium))
                                        .multilineTextAlignment(.center)
//                                        .frame(width: Constants.kWidth * 0.25)
                                }
                                .buttonStyle(PlainButtonStyle())
                            .padding(.bottom,50)
                        }
                        .focusSection()
                }
            }
        }
        .onAppear(){
//            DispatchQueue.main.asyncAfter(deadline: .now() + 0.75) {
//                self.isFocusTextfield = true
//            }
            self.isFocusTextfield = true
        }
    }
}


#Preview {
    SignInTvView()
}

struct ToastModifier: ViewModifier {
    @Binding var isPresented: Bool
    let message: String

    func body(content: Content) -> some View {
        content.overlay(
            Group {
                if isPresented {
                    ToastView(message: message)
                        .onAppear {
                            DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                                isPresented = false
                            }
                        }
                }
            }
        )
    }
}

extension View {
    func toast(isPresented: Binding<Bool>, message: String) -> some View {
        self.modifier(ToastModifier(isPresented: isPresented, message: message))
    }
}

struct ToastView: View {
    let message: String

    var body: some View {
        HStack(spacing: 0){
            Image("logo_f_ott")
                .resizable()
                .scaledToFit()
                .frame(width: 50,height: 50)
                .padding(.trailing,10)
            Text(message)
                
        }
        .padding()
        .frame(width: 300)
        .background(Color.secondary)
        .foregroundColor(Color.primary)
        .cornerRadius(10)
        .opacity(0.9)
        .animation(.easeInOut(duration: 0.4))
        .padding(.leading,Constants.kWidth * 0.8)
        
    }
}
