//
//  alert_ui.swift
//  MissionOTT
//
//  Created by Uthiramoorthy Manickam on 22/08/23.
//

import SwiftUI
import FridaayOttCore



struct AlertUiView: View {
    
    @Environment(\.presentationMode) var presentationMode: Binding<PresentationMode>
    @ObservedObject var getUserDefaultModel: GetUserDefaultModel = GetUserDefaultModel()
    
    var errorResponeModel:ErrorResponseModel?
   
   @State var isSignInNavigation = false
   @State var isContentViewNavigation = false
    
    
    var body: some View {
        ZStack() {
            VStack() {
                Image(systemName: errorResponeModel?.returnErrorType.rawValue ?? "")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .foregroundColor(errorResponeModel?.returnErrorType == .error ?  .red : .yellow)
                    .frame(width: 50.0,height: 50.0)
                    .padding(.bottom,10)
                
                Text("action_error_code \(errorResponeModel?.ucErrorCode ?? "")")
//                                .font(.body)
                                .foregroundColor(Color(ColorTheme.whiteLabel))
                                .fontWeight(.bold)
                                .font(.system(size: 14))
                                .padding(.bottom,20)
                                
                
                Text(LocalizedStringKey(errorResponeModel!.ucErrorCodeMessage))
//                Text("action_auth_error")
                    .foregroundColor(Color(ColorTheme.buttonGettingStart))
                    .fontWeight(.bold)
                    .font(.system(size: 20))
                    .padding(.bottom,20)
                
                Text(LocalizedStringKey(errorResponeModel!.ucErrorCodeDescription))
                    .foregroundColor(Color(ColorTheme.whiteLabel))
                    .fontWeight(.bold)
                    .font(.system(size: 20))
                    .padding(.leading,20)
                    .padding(.trailing,20)
                    .padding(.bottom,20)
                    .multilineTextAlignment(.leading)
                    .lineLimit(3)
                    .overlay(
                        VStack {
                            Spacer()
                            Rectangle().frame(width: UIScreen.main.bounds.size.width -  70, height: 2)
                                .foregroundColor(.white)
                            
                            
                            
                        }
                    ).padding(.bottom,20)
                
                
                HStack {
                    Spacer()
                    Button(){
                        print("\(getUserDefaultModel.getSignUpEmailId()) <- check condition -> \(String(describing: errorResponeModel?.ucErrorCode))")
                        if (!getUserDefaultModel.getSignUpEmailId().isEmpty && (errorResponeModel?.ucErrorCode == "UC40011" || errorResponeModel?.ucErrorCode == "UC40013")){
                            isSignInNavigation = true
                            
                        }else if(errorResponeModel?.ucErrorCode == "UC40012"){
                            isContentViewNavigation = true
                        }
                        else{
                            presentationMode.wrappedValue.dismiss()
                        }
                    }label: {
                        Text("OK")
                            .fontWeight(.bold)
                            .padding(.horizontal, 25)
                            .padding(.vertical, 12)
                            .foregroundColor(.white)
                            .background(.blue)
                            .cornerRadius(8)
                        
                    }
                    .padding(.trailing,30)
                    NavigationLink("", destination: LoginView(),isActive: $isSignInNavigation)
                    NavigationLink("", destination: LoginView(),isActive: $isContentViewNavigation)
                }
                
                Spacer()
                
            }
            
        }
        .padding(.top,120)
        .frame(width: UIScreen.main.bounds.width, height: UIScreen.main.bounds.height)
        .background(.black)
    }
}


struct alertView: PreviewProvider {
    
    static var previews: some View {
        
        AlertUiView().environment(\.locale, .init(identifier:"en"))
        AlertUiView().environment(\.locale, .init(identifier:"ccp-BD"))
    }
}
