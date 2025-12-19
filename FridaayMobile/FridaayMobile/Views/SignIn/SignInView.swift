//
//  login_ui.swift
//  MissionOTT
//
//  Created by InovatrikPc on 18/08/23.
//

import SwiftUI
import FridaayOttCore
import Combine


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

struct EmailTextFieldStyleForiPad: TextFieldStyle {
    @Binding var focused: Bool
    func _body(configuration: TextField<Self._Label>) -> some View {
        configuration
            .frame(width: UIScreen.main.bounds.size.width - 40,height: 55)
            .background(
                RoundedRectangle(cornerRadius: 5)
                    .stroke(focused ? Color.white : Color.clear, lineWidth: 1.5)
                    .padding(.leading,-9.0)
                    .padding(.trailing,11.5)
                    .textCase(.lowercase)
            )
    }
}


struct PassWordTextFieldStyle: TextFieldStyle {
    @Binding var focused: Bool
    func _body(configuration: TextField<Self._Label>) -> some View {
        configuration
            .frame(width: UIScreen.main.bounds.size.width - 40,height: 48)
            .background(
                RoundedRectangle(cornerRadius: 5)
                    .stroke(focused ? Color.white : Color.clear, lineWidth: 1.5)
                    .padding(.leading,-9.0)
                    .padding(.trailing,11.5)
            )
    }
}


struct LoginView: View {
    
    @State var placeholder = "action_password_hint"
    @State var isSecure: Bool = true
    @State var isEditing = false
    @State var isNavigateToForgotPassword = false
    @State var isOpenForgotPassword = false
    @State public var storeViewName:String = ""
    
    
    
    @StateObject var loginViewModel: SignInViewModel = SignInViewModel()
    @ObservedObject var getUserDefaultModel: GetUserDefaultModel = GetUserDefaultModel()
    
    @Environment(\.horizontalSizeClass) var horizontalSizeClass
    
    
    
    var body: some View {
        if UIDevice.current.userInterfaceIdiom == .pad {
            GeometryReader { geometry in
                //        NavigationView{
                ZStack(alignment: .center) {
                    Color.black
                        .ignoresSafeArea()
                    
                    
                    VStack() {
                        LogoImageView()
                        EmailTextField(
                            placeholder: Text("action_email_hint").foregroundColor(Color(ColorPalette.ott_palette_grey_500)),
                            text: $loginViewModel.emailId,loginViewModel: loginViewModel, editingChanged: { edit in
                                
                                self.isEditing  = edit
                            }
                        ).padding(.leading,10)
                        
                            .frame(width: UIScreen.main.bounds.size.width - 40, height: 60, alignment: .leading)
                        //                        .textFieldStyle(.plain)
                            .background(LinearGradient(
                                colors: [Color(ColorPalette.textfield_gradient_start), Color(ColorPalette.textfield_gradient_end)],
                                startPoint: .leading,
                                endPoint: .trailing
                            ))
                        
                            .textContentType(.emailAddress)
                            .cornerRadius(5)
                            .multilineTextAlignment(.leading)
                            .padding(.top, 15)
                            .padding(.bottom, 10)
                            .foregroundColor(.white)
                            .textFieldStyle(EmailTextFieldStyleForiPad(focused: $isEditing))
                            .keyboardType(.emailAddress)
                        // Password Widget
                        ZStack(alignment: .trailing) {
                            Group{
                                
                                if self.isSecure {
                                    ZStack(alignment: .leading){
                                        if loginViewModel.passwordStr.isEmpty {
                                            Text(LocalizedStringKey(self.placeholder)).foregroundColor(Color(ColorPalette.ott_palette_grey_500))
                                        }
                                        SecureField("", text: $loginViewModel.passwordStr )
                                        
                                    }
                                } else {
                                    TextField("" , text: $loginViewModel.passwordStr)
                                        .placeholder(when: loginViewModel.passwordStr.isEmpty){
                                            Text(LocalizedStringKey(self.placeholder))
                                                .foregroundColor(Color(ColorPalette.ott_palette_grey_500))
                                        }
                                }
                            }
                            Button {
                                self.isSecure.toggle()
                            } label: {
                                Image(systemName: isSecure ? "lock.fill" : "lock.open")
                            }
                        }.padding(.all, 10)
                            .frame(width: UIScreen.main.bounds.size.width - 40, height: 60, alignment: .center)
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
                        // Sign In Widget
                        OttButtonView(
                            buttonText: LocalizedStringKey("action_sign_in_button"),
                            buttonColor: (loginViewModel.loginValidation() != nil)  ?                                 Color(ColorPalette.ott_palette_grey_600)
                            : Color(ColorPalette.ottOceanBlue),
                            buttonBorderColor: (loginViewModel.loginValidation() != nil)  ?                                 Color(ColorPalette.ott_palette_grey_600)
                            : Color(ColorPalette.ottOceanBlue),
                            buttonTextColor: .white,
                            width: Constants.kWidth * 0.96,
                            height: Constants.kHeight * 0.05,
                            textSize: 20,
                            onTapAction: {
                                // Show error message here
                                if let errorMessage = loginViewModel.loginValidation() {
                                    print(errorMessage)
                                    return
                                }
                                
                                // Call login API her
                                loginViewModel.callPerformLogin(viewCallBack: {},viewErrorCallBack:{
                                    errorResonse in
                                    print(" eroor values \(errorResonse)")
                                })
                                
                                if (!getUserDefaultModel.getSignUpEmailId().isEmpty){
                                    getUserDefaultModel.removeSignUpEmailId()
                                }
                                
                            }
                        )
                        .padding(.top,10)
                        if(loginViewModel.isSignInNavigation){
                            NavigationLink("",destination: SelectProfileView(),isActive: $loginViewModel.isSignInNavigation)
                        }
                        
                        Button(action: {
                            isOpenForgotPassword = true
                        }){
                            HStack {
                                //                            Spacer()
                                Text("action_forgot_password")
                                    .foregroundColor(Color(ColorPalette.ott_palette_grey_500))
                                    .fontWeight(.bold)
                                    .font(.system(size: 18))
                                    .padding(.trailing,20)
                                    .padding(.top,20)
                                    .frame( alignment: .topTrailing)
                            }
                        }
                        .fullScreenCover(isPresented: $isOpenForgotPassword) {
                            VStack(alignment: .leading){
                                HStack {
                                    Button(action: {
                                        isOpenForgotPassword = false
                                    }){
                                        Image(systemName: "chevron.backward")
                                            .aspectRatio(contentMode: .fit)
                                            .foregroundColor(.white)
                                            .padding(.all,10)
                                            .background(.gray.opacity(0.6))
                                            .clipShape(Circle())
                                    }
                                    
                                    //                                    Text("Go back")
                                    //                                        .foregroundStyle(.white)
                                    Spacer()
                                    Button(action: {
                                        isOpenForgotPassword = false
                                    }){
                                        Image(systemName: "multiply")
                                            .aspectRatio(contentMode: .fit)
                                            .foregroundColor(.white)
                                            .padding(.all,10)
                                            .background(.gray.opacity(0.6))
                                            .clipShape(Circle())
                                            .padding(.trailing,10)
                                    }
                                }
                                .padding(.top,10)
                                .padding(.leading,10)
                                SwiftUIWebView(url: URL(string: CommonUrlConstants.forgotPasswordUrl)!)
                            }
                            .background(.black)
                        }
                        NavigationLink("", destination: ForgotPasswordView(),isActive: $isNavigateToForgotPassword)
                        // Need Help Text Widget
                        
                        //                            NavigationLink(destination: LoginViewV()) {
                        //                    Button(action: {}){
                        //                        Text("action_need_help")
                        //                            .foregroundColor(Color(ColorPalette.ott_palette_grey_500))
                        //                            .fontWeight(.bold)
                        //                            .font(.system(size: 14))
                        //
                        //                            .frame(width: UIScreen.main.bounds.size.width - 80, height: 30, alignment: .center)
                        //                    }
                        //
                        //                                        }
                        // SignUp Widget
                        NavigationLink(destination: SignUpView()) {
                            
                            
                            EmptyView()
                            
                            Text("action_new_sign_up").padding().background(Color.black)
                                .foregroundColor(Color(ColorPalette.ott_palette_grey_500))
                                .font(.system(size: 18,weight: .semibold))
                            
                            
                        }
                        Spacer()
                        
                    }
                    if(loginViewModel.isShowLoaderView) {
                        ProgressViewLoader()
                    }
                    
                } .onAppear(){
                    
                    print("enter on appear \(getUserDefaultModel.getSignUpEmailId())")
                    if (!getUserDefaultModel.getSignUpEmailId().isEmpty){
                        loginViewModel.emailId = getUserDefaultModel.getSignUpEmailId()
                    }
                }
            }
        }else if horizontalSizeClass == .compact{
            GeometryReader { geometry in
                //        NavigationView{
                ZStack(alignment: .center) {
                    Color.black
                        .ignoresSafeArea()
                    
                    
                    VStack() {
                        LogoImageView()
                        EmailTextField(
                            placeholder: Text("action_email_hint").foregroundColor(Color(ColorPalette.ott_palette_grey_500)),
                            text: $loginViewModel.emailId,loginViewModel: loginViewModel, editingChanged: { edit in
                                
                                self.isEditing  = edit
                            }
                        ).padding(.leading,10)
                        
                            .frame(width: UIScreen.main.bounds.size.width - 40, height: 50, alignment: .leading)
                        //                        .textFieldStyle(.plain)
                            .background(LinearGradient(
                                colors: [Color(ColorPalette.textfield_gradient_start), Color(ColorPalette.textfield_gradient_end)],
                                startPoint: .leading,
                                endPoint: .trailing
                            ))
                        
                            .textContentType(.emailAddress)
                            .cornerRadius(5)
                            .multilineTextAlignment(.leading)
                            .padding(.top, 15)
                            .padding(.bottom, 10)
                            .foregroundColor(.white)
                            .textFieldStyle(EmailTextFieldStyle(focused: $isEditing))
                            .keyboardType(.emailAddress)
                        // Password Widget
                        ZStack(alignment: .trailing) {
                            Group{
                                
                                if self.isSecure {
                                    ZStack(alignment: .leading){
                                        if loginViewModel.passwordStr.isEmpty {
                                            Text(LocalizedStringKey(self.placeholder)).foregroundColor(Color(ColorPalette.ott_palette_grey_500))
                                        }
                                        SecureField("", text: $loginViewModel.passwordStr )
                                        
                                    }
                                } else {
                                    TextField("" , text: $loginViewModel.passwordStr)
                                        .placeholder(when: loginViewModel.passwordStr.isEmpty){
                                            Text(LocalizedStringKey(self.placeholder))
                                                .foregroundColor(Color(ColorPalette.ott_palette_grey_500))
                                        }
                                }
                            }
                            Button {
                                self.isSecure.toggle()
                            } label: {
                                Image(systemName: isSecure ? "lock.fill" : "lock.open")
                            }
                        }.padding(.all, 10)
                            .frame(width: UIScreen.main.bounds.size.width - 40, height: 50, alignment: .center)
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
                        // Sign In Widget
                        OttButtonView(
                            buttonText: LocalizedStringKey("action_sign_in_button"),
                            buttonColor: (loginViewModel.loginValidation() != nil)  ?                                 Color(ColorPalette.ott_palette_grey_600)
                            : Color(ColorPalette.ottOceanBlue),
                            buttonBorderColor: (loginViewModel.loginValidation() != nil)  ?                                 Color(ColorPalette.ott_palette_grey_600)
                            : Color(ColorPalette.ottOceanBlue),
                            buttonTextColor: .white,
                            width: Constants.kWidth * 0.90,
                            height: Constants.kHeight * 0.06,
                            onTapAction: {
                                // Show error message here
                                if let errorMessage = loginViewModel.loginValidation() {
                                    print(errorMessage)
                                    return
                                }
                                
                                // Call login API her
                                loginViewModel.callPerformLogin(viewCallBack: {},viewErrorCallBack:{
                                    errorResonse in
                                    print(" eroor values \(errorResonse)")
                                })
                                
                                if (!getUserDefaultModel.getSignUpEmailId().isEmpty){
                                    getUserDefaultModel.removeSignUpEmailId()
                                }
                                
                            }
                        )
                        .padding(.top,10)
                        if(loginViewModel.isSignInNavigation){
                            NavigationLink("",destination: SelectProfileView(),isActive: $loginViewModel.isSignInNavigation)
                        }
                        
                        Button(action: {
                            isOpenForgotPassword = true
                        }){
                            HStack {
                                //                            Spacer()
                                Text("action_forgot_password")
                                    .foregroundColor(Color(ColorPalette.ott_palette_grey_500))
                                    .fontWeight(.bold)
                                    .font(.system(size: 14))
                                    .padding(.trailing,20)
                                    .padding(.top,10)
                                    .frame( alignment: .topTrailing)
                            }
                        }
                        .fullScreenCover(isPresented: $isOpenForgotPassword) {
                            VStack(alignment: .leading){
                                HStack {
                                    Button(action: {
                                        isOpenForgotPassword = false
                                    }){
                                        Image(systemName: "chevron.backward")
                                            .aspectRatio(contentMode: .fit)
                                            .foregroundColor(.white)
                                            .padding(.all,10)
                                            .background(.gray.opacity(0.6))
                                            .clipShape(Circle())
                                    }
                                    
                                    //                                    Text("Go back")
                                    //                                        .foregroundStyle(.white)
                                    Spacer()
                                    Button(action: {
                                        isOpenForgotPassword = false
                                    }){
                                        Image(systemName: "multiply")
                                            .aspectRatio(contentMode: .fit)
                                            .foregroundColor(.white)
                                            .padding(.all,10)
                                            .background(.gray.opacity(0.6))
                                            .clipShape(Circle())
                                            .padding(.trailing,10)
                                    }
                                }
                                .padding(.top,10)
                                .padding(.leading,10)
                                SwiftUIWebView(url: URL(string: CommonUrlConstants.forgotPasswordUrl)!)
                            }
                            .background(.black)
                        }
                        NavigationLink("", destination: ForgotPasswordView(),isActive: $isNavigateToForgotPassword)
                        // Need Help Text Widget
                        
                        //                            NavigationLink(destination: LoginViewV()) {
                        //                    Button(action: {}){
                        //                        Text("action_need_help")
                        //                            .foregroundColor(Color(ColorPalette.ott_palette_grey_500))
                        //                            .fontWeight(.bold)
                        //                            .font(.system(size: 14))
                        //
                        //                            .frame(width: UIScreen.main.bounds.size.width - 80, height: 30, alignment: .center)
                        //                    }
                        //
                        //                                        }
                        // SignUp Widget
                        NavigationLink(destination: SignUpView()) {
                            
                            
                            EmptyView()
                            
                            Text("action_new_sign_up").padding().background(Color.black)
                                .foregroundColor(Color(ColorPalette.ott_palette_grey_500))
                                .font(.system(size: 14,weight: .semibold))
                            
                            
                        }
                        Spacer()
                        
                    }
                    if(loginViewModel.isShowLoaderView) {
                        ProgressViewLoader()
                    }
                    
                } .onAppear(){
                    
                    print("enter on appear \(getUserDefaultModel.getSignUpEmailId())")
                    if (!getUserDefaultModel.getSignUpEmailId().isEmpty){
                        loginViewModel.emailId = getUserDefaultModel.getSignUpEmailId()
                    }

                }
            }
        }
        
        
        //        }.environment(\.layoutDirection, .leftToRight)
        //            .navigationTitle("Login")
        //            .navigationBarHidden(true)
        //            .accentColor(.red)
        
        
    }
}


//struct loginView: PreviewProvider {
//    static var previews: some View {
//        LoginView(notificationManager: NotificationManager()).environment(\.locale, .init(identifier:"en"))
////        LoginView().environment(\.locale, .init(identifier:"ccp-BD"))
//        
//    }
//}

extension View {
    func placeholder<Content: View>(
        when shouldShow: Bool,
        alignment: Alignment = .leading,
        @ViewBuilder placeholder: () -> Content) -> some View {
            
            ZStack(alignment: alignment) {
                placeholder().opacity(shouldShow ? 1 : 0)
                self
            }
        }
}

struct LogoImageView: View {
    var body: some View {
        Image("logo_text_ott")
            .resizable()
            .renderingMode(.none)
            .aspectRatio(contentMode: .fit)
            .frame(width: 120, height: 80, alignment: .center)
    }
}
