//
//  OtpVerifyView.swift
//  MobileOTT
//
//  Created by Uthiramoorthy Manickam on 28/08/23.
//

import SwiftUI
import SimpleToast
import FridaayOttCore


struct OtpTextField: View {
    
    @State  var text = ""
    @State  var isSecured  = true
    
    let placeholder = "action_otp_placeholder"
    
    
    @State var isSecure: Bool = true
    
    var editingChanged: (Bool)->() = { _ in }
    var commit: ()->() = { }
    
    var body: some View {
        ZStack(alignment: .trailing) {
            Group{
                
                if isSecure {
                    ZStack(alignment: .leading){
                        if text.isEmpty {
                            Text(placeholder).foregroundColor(Color(ColorPalette.ott_palette_grey_500))
                                .lineLimit(nil)
                                .keyboardType(.numberPad)
                        }
                        SecureField("", text: $text)
                        
                    }
                } else {
                    TextField(placeholder, text: $text)
                        .keyboardType(.numberPad)
                }
            }
        }
        .padding(.all, 10)
        .frame(width: UIScreen.main.bounds.size.width - 40, height: 50, alignment: .center)
        .textFieldStyle(.plain)
        .background(Color(ColorTheme.calendarWeekTitleColor))
        .textContentType(.password)
        .cornerRadius(5)
        .multilineTextAlignment(.leading)
        .foregroundColor(.white)
    }
    
}

struct EmailTextFieldOTP: View {
    var placeholder: Text
    @Binding var text: String
    
    
    var editingChanged: (Bool)->() = { text in
        
    }
    var commit: ()->() = { }
    
    var body: some View {
        ZStack(alignment: .leading) {
            if text.isEmpty { placeholder }
            TextField("", text: $text, onEditingChanged: editingChanged, onCommit: commit).padding(.leading,0)
        }.padding(.leading,0)
            .disabled(true)
    }
    
}

struct OtpVerifyView: View {
    
    
    
    //OTP
    @State  var isSecured  = true
    
    let placeholder = "action_otp_placeholder"
    let placeholderPassword = "action_create_password_hint"
    
    
    @State var isSecure: Bool = true
    @State var isOtpEdit: Bool = false
    @State var isPassWordEdit: Bool = false
    @Environment(\.horizontalSizeClass) var horizontalSizeClass
    
    @ObservedObject var otpVerifyViewModel: OtpVerifyViewModel = OtpVerifyViewModel()
    @ObservedObject var signUpViewModel: SignUpViewModel = SignUpViewModel()
    var emailAddress : String
    var getStatusFromSignUp: Int
    init(emailAddress: String, getStatusFromSignUp: Int) {
        
        self.emailAddress = emailAddress
        self.getStatusFromSignUp = getStatusFromSignUp
        otpVerifyViewModel.emailId = emailAddress
        otpVerifyViewModel.statusCode = getStatusFromSignUp
    }
    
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
                        
                        
                        
                        EmailTextFieldOTP(
                            placeholder: Text("action_email_hint").foregroundColor(Color(ColorPalette.ott_palette_grey_500)),
                            text: $otpVerifyViewModel.emailId
                            
                        ).padding(.all, 10)
                        
                            .frame(width: UIScreen.main.bounds.size.width - 40, height: 60, alignment: .leading)
                            .textFieldStyle(.plain)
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
                            .autocapitalization(.none)
                        
                        
                        // SignUp OTP Enter Widget
                        if !otpVerifyViewModel.isShowPasswordWidget{
                            ZStack(alignment: .trailing) {
                                Group{
                                    
                                    if isSecure {
                                        ZStack(alignment: .leading){
                                            if otpVerifyViewModel.otp.isEmpty {
                                                Text(LocalizedStringKey(placeholder)).foregroundColor(Color(ColorPalette.ott_palette_grey_500))
                                            }
                                            SecureField("", text: $otpVerifyViewModel.otp)
                                                .keyboardType(.numberPad)
                                                .onTapGesture {
                                                    isOtpEdit = true
                                                }
                                            
                                        }
                                    } else {
                                        TextField(LocalizedStringKey(placeholder), text: $otpVerifyViewModel.otp)
                                            .keyboardType(.numberPad)
                                        TextField("" , text: $otpVerifyViewModel.otp)
                                            .placeholder(when: otpVerifyViewModel.otp.isEmpty){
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
                            }
                            .padding(.all, 10)
                            .frame(width: UIScreen.main.bounds.size.width - 40, height: 60, alignment: .center)
                            .textFieldStyle(.plain)
                            .background(LinearGradient(
                                colors: [Color(ColorPalette.textfield_gradient_start), Color(ColorPalette.textfield_gradient_end)],
                                startPoint: .leading,
                                endPoint: .trailing
                            ))
                            .overlay(
                                RoundedRectangle(cornerRadius: 5)
                                    .stroke(isOtpEdit == true ? Color(ColorPalette.ottOceanBlue) : .clear, lineWidth: 5)
                            )
                            .textContentType(.password)
                            .cornerRadius(5)
                            .multilineTextAlignment(.leading)
                            .foregroundColor(.white)
                        }
                        
                        
                        // SignUp Success Password Widget
                        if otpVerifyViewModel.isShowPasswordWidget {
                            ZStack(alignment: .trailing) {
                                Group{
                                    
                                    if self.isSecure {
                                        ZStack(alignment: .leading){
                                            if otpVerifyViewModel.signUpPassword.isEmpty {
                                                Text(LocalizedStringKey(self.placeholderPassword)).foregroundColor(Color(ColorPalette.ott_palette_grey_500))
                                            }
                                            SecureField("", text: $otpVerifyViewModel.signUpPassword )
                                                .onTapGesture {
                                                    isPassWordEdit =  true
                                                }
                                            
                                        }
                                    } else {
                                        TextField("" , text: $otpVerifyViewModel.signUpPassword)
                                            .placeholder(when: otpVerifyViewModel.signUpPassword.isEmpty){
                                                Text(LocalizedStringKey(self.placeholderPassword))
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
                                .overlay(
                                    RoundedRectangle(cornerRadius: 5)
                                        .stroke(isPassWordEdit == true ? Color(ColorPalette.ottOceanBlue) : .clear, lineWidth: 5)
                                )
                                .textContentType(.password)
                                .cornerRadius(5)
                                .multilineTextAlignment(.leading)
                                .foregroundColor(.white)
                        }
                        
                        
                        // OTP Verify Button Widget
                        if !otpVerifyViewModel.isShowPasswordWidget
                        {
                            if UIDevice.current.userInterfaceIdiom == .pad {
                                OtpVerifyButtonWidgetForiPad(otpVerifyViewModel: otpVerifyViewModel, statusCode: getStatusFromSignUp)
                            }else if horizontalSizeClass == .compact{
                                OtpVerifyButtonWidget(otpVerifyViewModel: otpVerifyViewModel, statusCode: getStatusFromSignUp)
                            }
                            
                        }else{
                            if UIDevice.current.userInterfaceIdiom == .pad {
                                signUpSuccessButtonWidgetForiPad(otpVerifyViewModel: otpVerifyViewModel,statusCodeForPassword: getStatusFromSignUp)
                            }else if horizontalSizeClass == .compact{
                                signUpSuccessButtonWidget(otpVerifyViewModel: otpVerifyViewModel, statusCodeForPassword: getStatusFromSignUp)
                            }
                            
                        }
                        NavigationLink("", destination: SelectProfileView(),isActive: $otpVerifyViewModel.isOTPVerifyNavigation)
                        Spacer()
                        
                    }
                    
                }
                //        .navigationBarTitle("")
                .navigationBarBackButtonHidden(false)
                .accentColor(.white)
            }
        }else if horizontalSizeClass == .compact{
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
                            .font(.system(size: 24))
                            .padding(.top, 20)
                        
                        
                        
                        
                        Text("action_email_sign_in")
                            .foregroundColor(Color(ColorPalette.ott_palette_grey_500))
                            .fontWeight(.bold)
                            .font(.system(size: 14))
                            .padding(.top, 15)
                            .padding(.bottom, 10)
                            .multilineTextAlignment(.center)
                        
                        
                        
                        EmailTextFieldOTP(
                            placeholder: Text("action_email_hint").foregroundColor(Color(ColorPalette.ott_palette_grey_500)),
                            text: $otpVerifyViewModel.emailId
                            
                        ).padding(.all, 10)
                        
                            .frame(width: UIScreen.main.bounds.size.width - 40, height: 50, alignment: .leading)
                            .textFieldStyle(.plain)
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
                            .autocapitalization(.none)
                        
                        
                        // SignUp OTP Enter Widget
                        if !otpVerifyViewModel.isShowPasswordWidget{
                            ZStack(alignment: .trailing) {
                                Group{
                                    
                                    if isSecure {
                                        ZStack(alignment: .leading){
                                            if otpVerifyViewModel.otp.isEmpty {
                                                Text(LocalizedStringKey(placeholder)).foregroundColor(Color(ColorPalette.ott_palette_grey_500))
                                            }
                                            SecureField("", text: $otpVerifyViewModel.otp)
                                                .keyboardType(.numberPad)
                                                .onTapGesture {
                                                    isOtpEdit = true
                                                }
                                            
                                        }
                                    } else {
                                        TextField(LocalizedStringKey(placeholder), text: $otpVerifyViewModel.otp)
                                            .keyboardType(.numberPad)
                                        TextField("" , text: $otpVerifyViewModel.otp)
                                            .placeholder(when: otpVerifyViewModel.otp.isEmpty){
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
                            }
                            .padding(.all, 10)
                            .frame(width: UIScreen.main.bounds.size.width - 40, height: 50, alignment: .center)
                            .textFieldStyle(.plain)
                            .background(LinearGradient(
                                colors: [Color(ColorPalette.textfield_gradient_start), Color(ColorPalette.textfield_gradient_end)],
                                startPoint: .leading,
                                endPoint: .trailing
                            ))
                            .overlay(
                                RoundedRectangle(cornerRadius: 5)
                                    .stroke(isOtpEdit == true ? Color(ColorPalette.ottOceanBlue) : .clear, lineWidth: 5)
                            )
                            .textContentType(.password)
                            .cornerRadius(5)
                            .multilineTextAlignment(.leading)
                            .foregroundColor(.white)
                        }
                        
                        
                        // SignUp Success Password Widget
                        if otpVerifyViewModel.isShowPasswordWidget {
                            ZStack(alignment: .trailing) {
                                Group{
                                    
                                    if self.isSecure {
                                        ZStack(alignment: .leading){
                                            if otpVerifyViewModel.signUpPassword.isEmpty {
                                                Text(LocalizedStringKey(self.placeholderPassword)).foregroundColor(Color(ColorPalette.ott_palette_grey_500))
                                            }
                                            SecureField("", text: $otpVerifyViewModel.signUpPassword )
                                                .onTapGesture {
                                                    isPassWordEdit =  true
                                                }
                                            
                                        }
                                    } else {
                                        TextField("" , text: $otpVerifyViewModel.signUpPassword)
                                            .placeholder(when: otpVerifyViewModel.signUpPassword.isEmpty){
                                                Text(LocalizedStringKey(self.placeholderPassword))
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
                                .overlay(
                                    RoundedRectangle(cornerRadius: 5)
                                        .stroke(isPassWordEdit == true ? Color(ColorPalette.ottOceanBlue) : .clear, lineWidth: 5)
                                )
                                .textContentType(.password)
                                .cornerRadius(5)
                                .multilineTextAlignment(.leading)
                                .foregroundColor(.white)
                        }
                        
                        
                        // OTP Verify Button Widget
                        if !otpVerifyViewModel.isShowPasswordWidget
                        {
                            OtpVerifyButtonWidget(otpVerifyViewModel: otpVerifyViewModel, statusCode: getStatusFromSignUp)
                        }else {
                            signUpSuccessButtonWidget(otpVerifyViewModel: otpVerifyViewModel, statusCodeForPassword: getStatusFromSignUp)
                        }
                        NavigationLink("", destination: SelectProfileView(),isActive: $otpVerifyViewModel.isOTPVerifyNavigation)
                        Spacer()
                        
                    }
                    
                }
                .onAppear(){
                    printLog("Status Code from signUp -> \(getStatusFromSignUp)")
                }
                //        .navigationBarTitle("")
                .navigationBarBackButtonHidden(false)
                .accentColor(.white)
            }
        }
    }
    
}

struct OtpVerifyView_Previews: PreviewProvider {
    @State static var mailId : String = ""
    
    static var previews: some View {
        OtpVerifyView(emailAddress: "raj@kumar.com", getStatusFromSignUp: 0)
    }
}

struct OtpVerifyButtonWidget: View {
    @ObservedObject var otpVerifyViewModel: OtpVerifyViewModel = OtpVerifyViewModel()
    @State public var statusCode: Int
    @Inject
    var userDefaults: UserDefaultSource?
    var body: some View {
        //        VStack{
        OttButtonView(
            buttonText: LocalizedStringKey("action_confirm"),
            buttonColor: (otpVerifyViewModel.OTPInputValidation() != nil)  ?                                 Color(ColorPalette.ott_palette_grey_600)
            : Color(ColorPalette.ottOceanBlue),
            buttonBorderColor: (otpVerifyViewModel.OTPInputValidation() != nil) ?                                 Color(ColorPalette.ott_palette_grey_600)
            : Color(ColorPalette.ottOceanBlue),
            buttonTextColor: .white,
            width: Constants.kWidth * 0.90,
            height: Constants.kHeight * 0.06,
            onTapAction: {
                if let errorMessage = otpVerifyViewModel.OTPInputValidation() {
                    print(errorMessage)
                    return
                }
                
                // Call login API her
                if (otpVerifyViewModel != nil){
                    print("OTP verify viewModel Not Null iPhone")
                    if(statusCode != 303){
                        printLog("Not equal to 303 called >>>>")
                        otpVerifyViewModel.callOtpVerfiyAPI(viewCallBack: {},viewErrorCallBack:{
                            errorResponse in
                            print(" OTP verify error values \(errorResponse)")
                        })
                    }else{
                        printLog("Equal to 303 called >>>>")
                        otpVerifyViewModel.callSubscribedOtpVerfiyAPI(viewCallBack: {},viewErrorCallBack:{
                            errorResponse in
                            print(" OTP verify error values \(errorResponse)")
                        })
                    }
                    
                    
                } else{
                    print("OTP verify view mode null values ")
                }
            }
        )
        .padding(.top, 15)
        .padding(.bottom, 10)
        //            Button(action: {
        //                if let errorMessage = otpVerifyViewModel.OTPInputValidation() {
        //                    print(errorMessage)
        //                    return
        //                }
        //
        //                // Call login API her
        //                if (otpVerifyViewModel != nil){
        //                    print("OTP verify viewModel Not Null ")
        //
        //                    otpVerifyViewModel.callOtpVerfiyAPI(viewCallBack: {},viewErrorCallBack:{
        //                        errorResonse in
        //                        print(" OTP verify eroor values \(errorResonse)")
        //                    })
        //
        //                } else{
        //                    print("OTP verify view mode null values ")
        //                }
        //            },label: {
        //                Text("action_confirm")
        //                    .font(.system(size: 16,weight: Font.Weight.bold))
        //                    .bold()
        //                    .foregroundColor(.white)
        //
        //            })
        //            .clipShape(RoundedRectangle(cornerRadius: 5))
        //            .frame(width: UIScreen.main.bounds.size.width - 40, height: 50, alignment: .center)
        //            .background((otpVerifyViewModel.OTPInputValidation() != nil)  ?                                 Color(ColorPalette.ott_palette_grey_600)
        //                        : Color(ColorPalette.ottOceanBlue))
        //            //        .overlay(
        //            //            RoundedRectangle(cornerRadius: 5)
        //            //                .stroke(((otpVerifyViewModel.OTPInputValidation() != nil)  ?                                 Color(ColorPalette.ott_palette_grey_600)
        //            //                         : Color(ColorPalette.ottOceanBlue)),lineWidth: 1.5)
        //            //        )
        //            .padding(.top, 15)
        //            .padding(.bottom, 10)
        //        }
    }
}

struct signUpSuccessButtonWidget: View {
    @ObservedObject var otpVerifyViewModel: OtpVerifyViewModel = OtpVerifyViewModel()
    @State public var statusCodeForPassword: Int
    
    var body: some View {
        //        VStack{
        OttButtonView(
            buttonText: LocalizedStringKey("action_confirm"),
            buttonColor: (otpVerifyViewModel.PasswordInputValidation() != nil)  ?                                 Color(ColorPalette.ott_palette_grey_600)
            : Color(ColorPalette.ottOceanBlue),
            buttonBorderColor: (otpVerifyViewModel.PasswordInputValidation() != nil) ?                                 Color(ColorPalette.ott_palette_grey_600)
            : Color(ColorPalette.ottOceanBlue),
            buttonTextColor: .white,
            width: Constants.kWidth * 0.90,
            height: Constants.kHeight * 0.06,
            onTapAction: {
                if let errorMessage = otpVerifyViewModel.PasswordInputValidation() {
                    print(errorMessage)
                    return
                }
                
                // Call login API her
                if (otpVerifyViewModel != nil){
                    print("OTP verify viewModel Not Null ")
                    if(statusCodeForPassword != 303){
                        printLog("SignUp success API called iPhone >>>>")
                        otpVerifyViewModel.callSignUpSuccessAPI(viewCallBack: {},viewErrorCallBack:{
                            errorResonse in
                            print(" OTP verify eroor values \(errorResonse)")
                        })
                    }else{
                        printLog("SignUp 303 success API called iPhone >>>>")
                        otpVerifyViewModel.call303SignUpSuccessAPI(viewCallBack: {},viewErrorCallBack:{
                            errorResonse in
                            print(" OTP verify eroor values \(errorResonse)")
                        })
                    }
                } else{
                    print("OTP verify view mode null values ")
                }
            }
        )
        .padding(.top, 15)
        .padding(.bottom, 10)
        //        Button(action: {
        //            if let errorMessage = otpVerifyViewModel.PasswordInputValidation() {
        //                print(errorMessage)
        //                return
        //            }
        //
        //            // Call login API her
        //            if (otpVerifyViewModel != nil){
        //                print("OTP verify viewModel Not Null ")
        //
        //                otpVerifyViewModel.callSignUpSuccessAPI(viewCallBack: {},viewErrorCallBack:{
        //                    errorResonse in
        //                    print(" OTP verify eroor values \(errorResonse)")
        //                })
        //
        //            } else{
        //                print("OTP verify view mode null values ")
        //            }
        //        }){
        //            Text("action_confirm")
        //                .font(.system(size: 16,weight: Font.Weight.bold))
        //                .bold()
        //                .foregroundColor(.white)
        //        }
        //        .frame(width: UIScreen.main.bounds.size.width - 40, height: 50, alignment: .center)
        //        .background((otpVerifyViewModel.PasswordInputValidation() != nil)  ?                                 Color(ColorPalette.ott_palette_grey_600)
        //                    : Color(ColorPalette.ottOceanBlue))
        //        .overlay(
        //            RoundedRectangle(cornerRadius: 5)
        //                .stroke((otpVerifyViewModel.PasswordInputValidation() != nil)  ?                                 Color(ColorPalette.ott_palette_grey_600)
        //                        : Color(ColorPalette.ottOceanBlue),lineWidth: 1.5)
        //        )
        //        .padding(.top, 15)
        //        .padding(.bottom, 10)
        //    }
    }
}

struct OtpVerifyButtonWidgetForiPad: View {
    @ObservedObject var otpVerifyViewModel: OtpVerifyViewModel = OtpVerifyViewModel()
    @State public var statusCode: Int
    var body: some View {
        //        VStack{
        OttButtonView(
            buttonText: LocalizedStringKey("action_confirm"),
            buttonColor: (otpVerifyViewModel.OTPInputValidation() != nil)  ?                                 Color(ColorPalette.ott_palette_grey_600)
            : Color(ColorPalette.ottOceanBlue),
            buttonBorderColor: (otpVerifyViewModel.OTPInputValidation() != nil) ?                                 Color(ColorPalette.ott_palette_grey_600)
            : Color(ColorPalette.ottOceanBlue),
            buttonTextColor: .white,
            width: Constants.kWidth * 0.96,
            height: Constants.kHeight * 0.05,
            textSize: 20,
            onTapAction: {
                if let errorMessage = otpVerifyViewModel.OTPInputValidation() {
                    print(errorMessage)
                    return
                }
                
                // Call login API her
                if (otpVerifyViewModel != nil){
                    print("OTP verify viewModel Not Null iPad ")
                    if(statusCode != 303){
                        printLog("Not equal to 303 called >>>>")
                        otpVerifyViewModel.callOtpVerfiyAPI(viewCallBack: {},viewErrorCallBack:{
                            errorResponse in
                            print(" OTP verify error values \(errorResponse)")
                        })
                    }else{
                        printLog("Equal to 303 called >>>>")
                        otpVerifyViewModel.callSubscribedOtpVerfiyAPI(viewCallBack: {},viewErrorCallBack:{
                            errorResponse in
                            print(" OTP verify error values \(errorResponse)")
                        })
                    }
                } else{
                    print("OTP verify view mode null values ")
                }
            }
        )
        .padding(.top, 15)
        .padding(.bottom, 10)
        //            Button(action: {
        //                if let errorMessage = otpVerifyViewModel.OTPInputValidation() {
        //                    print(errorMessage)
        //                    return
        //                }
        //
        //                // Call login API her
        //                if (otpVerifyViewModel != nil){
        //                    print("OTP verify viewModel Not Null ")
        //
        //                    otpVerifyViewModel.callOtpVerfiyAPI(viewCallBack: {},viewErrorCallBack:{
        //                        errorResonse in
        //                        print(" OTP verify eroor values \(errorResonse)")
        //                    })
        //
        //                } else{
        //                    print("OTP verify view mode null values ")
        //                }
        //            },label: {
        //                Text("action_confirm")
        //                    .font(.system(size: 16,weight: Font.Weight.bold))
        //                    .bold()
        //                    .foregroundColor(.white)
        //
        //            })
        //            .clipShape(RoundedRectangle(cornerRadius: 5))
        //            .frame(width: UIScreen.main.bounds.size.width - 40, height: 50, alignment: .center)
        //            .background((otpVerifyViewModel.OTPInputValidation() != nil)  ?                                 Color(ColorPalette.ott_palette_grey_600)
        //                        : Color(ColorPalette.ottOceanBlue))
        //            //        .overlay(
        //            //            RoundedRectangle(cornerRadius: 5)
        //            //                .stroke(((otpVerifyViewModel.OTPInputValidation() != nil)  ?                                 Color(ColorPalette.ott_palette_grey_600)
        //            //                         : Color(ColorPalette.ottOceanBlue)),lineWidth: 1.5)
        //            //        )
        //            .padding(.top, 15)
        //            .padding(.bottom, 10)
        //        }
    }
}

struct signUpSuccessButtonWidgetForiPad: View {
    @ObservedObject var otpVerifyViewModel: OtpVerifyViewModel = OtpVerifyViewModel()
    @State public var statusCodeForPassword: Int
    var body: some View {
        //        VStack{
        OttButtonView(
            buttonText: LocalizedStringKey("action_confirm"),
            buttonColor: (otpVerifyViewModel.PasswordInputValidation() != nil)  ?                                 Color(ColorPalette.ott_palette_grey_600)
            : Color(ColorPalette.ottOceanBlue),
            buttonBorderColor: (otpVerifyViewModel.PasswordInputValidation() != nil) ?                                 Color(ColorPalette.ott_palette_grey_600)
            : Color(ColorPalette.ottOceanBlue),
            buttonTextColor: .white,
            width: Constants.kWidth * 0.96,
            height: Constants.kHeight * 0.05,
            textSize: 20,
            onTapAction: {
                if let errorMessage = otpVerifyViewModel.PasswordInputValidation() {
                    print(errorMessage)
                    return
                }
                
                // Call login API her
                if (otpVerifyViewModel != nil){
                    print("OTP verify viewModel Not Null ")
                    
                    if(statusCodeForPassword != 303){
                        printLog("SignUp success API called iPhone >>>>")
                        otpVerifyViewModel.callSignUpSuccessAPI(viewCallBack: {},viewErrorCallBack:{
                            errorResonse in
                            print(" OTP verify eroor values \(errorResonse)")
                        })
                    }else{
                        printLog("SignUp 303 success API called iPhone >>>>")
                        otpVerifyViewModel.call303SignUpSuccessAPI(viewCallBack: {},viewErrorCallBack:{
                            errorResonse in
                            print(" OTP verify eroor values \(errorResonse)")
                        })
                    }
                    
                } else{
                    print("OTP verify view mode null values ")
                }
            }
        )
        .padding(.top, 15)
        .padding(.bottom, 10)
        //        Button(action: {
        //            if let errorMessage = otpVerifyViewModel.PasswordInputValidation() {
        //                print(errorMessage)
        //                return
        //            }
        //
        //            // Call login API her
        //            if (otpVerifyViewModel != nil){
        //                print("OTP verify viewModel Not Null ")
        //
        //                otpVerifyViewModel.callSignUpSuccessAPI(viewCallBack: {},viewErrorCallBack:{
        //                    errorResonse in
        //                    print(" OTP verify eroor values \(errorResonse)")
        //                })
        //
        //            } else{
        //                print("OTP verify view mode null values ")
        //            }
        //        }){
        //            Text("action_confirm")
        //                .font(.system(size: 16,weight: Font.Weight.bold))
        //                .bold()
        //                .foregroundColor(.white)
        //        }
        //        .frame(width: UIScreen.main.bounds.size.width - 40, height: 50, alignment: .center)
        //        .background((otpVerifyViewModel.PasswordInputValidation() != nil)  ?                                 Color(ColorPalette.ott_palette_grey_600)
        //                    : Color(ColorPalette.ottOceanBlue))
        //        .overlay(
        //            RoundedRectangle(cornerRadius: 5)
        //                .stroke((otpVerifyViewModel.PasswordInputValidation() != nil)  ?                                 Color(ColorPalette.ott_palette_grey_600)
        //                        : Color(ColorPalette.ottOceanBlue),lineWidth: 1.5)
        //        )
        //        .padding(.top, 15)
        //        .padding(.bottom, 10)
        //    }
    }
}
