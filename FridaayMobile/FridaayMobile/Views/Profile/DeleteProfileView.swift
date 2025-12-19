//
//  DeleteProfileView.swift
//  MobileOTT
//
//  Created by Uthiramoorthy Manickam on 28/08/23.
//

import SwiftUI
import FridaayOttCore

struct DeleteProfileView: View {
    @Environment(\.dismiss) var dismiss
    
    @State var getSelectedUserId: String = ""
    
    @ObservedObject var deleteProfileViewModel: DeleteProfileViewModel = DeleteProfileViewModel()
    @Environment(\.horizontalSizeClass) var horizontalSizeClass
    
    var body: some View {
        if UIDevice.current.userInterfaceIdiom == .pad {
            GeometryReader { geometry in
        ZStack() {
            VStack() {
                Image(systemName: "exclamationmark.triangle")
//                    .resizable()
//                    .aspectRatio(contentMode: .fit)
//                    .foregroundColor(.yellow)
//                    .frame(width: 100,height: 100)
//                    .padding(.bottom,20)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .foregroundColor(.yellow)
                    .frame(width: 100,height: 100)
                    .padding(.bottom,10)
                
                
                Text("action_delete_profile_alert_confirmation")
//                    .foregroundColor(Color(ColorTheme.whiteLabel))
//                    .fontWeight(.bold)
//                    .font(.system(size: 24))
//                    .padding(.bottom,20)
//                    .multilineTextAlignment(.center)
                    .foregroundColor(Color(ColorPalette.ottOceanBlue))
                    .fontWeight(.bold)
                    .font(.system(size: 24))
                    .lineLimit(2)
                    .multilineTextAlignment(.center)
                    .padding(.bottom,20)
                    .padding(.leading,20)
                    .padding(.trailing,20)
                    .padding(.top,30)
                
                Text("action_delete_profile_alert")
//                    .foregroundColor(Color(ColorTheme.whiteLabel))
//                    .fontWeight(.bold)
//                    .font(.system(size: 22))
//                    .padding(.leading,20)
//                    .padding(.trailing,20)
//                    .padding(.bottom,80)
//                    .multilineTextAlignment(.leading)
//                    .lineLimit(3)
//                    .overlay(
//                        VStack {
//                            Spacer()
//                            Rectangle().frame(width: UIScreen.main.bounds.size.width -  50, height: 2)
//                                .foregroundColor(.white)
//
//
//
//                        }
//                    ).padding(.bottom,30)
                
                    .foregroundColor(Color(ColorTheme.whiteLabel))
                    .fontWeight(.bold)
                    .font(.system(size:24))
                    .padding(.leading,5)
                    .padding(.trailing,5        )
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
                
                
                HStack {
                    Button(){
                        dismiss()
                    }label: {
                        Text("action_keep_profile")
                            .fontWeight(.bold)
                            .font(.system(size: 20))
                            .padding(.horizontal, 24)
                            .padding(.vertical, 19)
                            .foregroundColor(.white)
                            .overlay(
                                RoundedRectangle(cornerRadius: 8)
                                    .stroke(Color.white, lineWidth: 2)
                            )
                            .padding(.trailing)
                    }
                  
                    OttButtonView(
                        buttonText: LocalizedStringKey("action_delete_profile"),
                        buttonColor: Color(ColorPalette.ottOceanBlue),
                        buttonBorderColor: Color(ColorPalette.ottOceanBlue),
                        buttonTextColor: .white,
                        width: Constants.kWidth * 0.30,
                        height: Constants.kHeight * 0.05,
                        textSize: 22,
                        onTapAction: {
                            deleteProfileViewModel.selectedUserId = getSelectedUserId
                             if(!deleteProfileViewModel.selectedUserId.isEmpty){
                              print("DeleteProfile viewModel Not Null ")
                              deleteProfileViewModel.callDeleteProfile(viewCallBack: {},viewErrorCallBack:{
                                 errorResponse in
                                  print(" error values \(errorResponse)")
                                })
                           }
                        }
                    )
                    
                    NavigationLink("", destination: SelectProfileView(), isActive: $deleteProfileViewModel.isNavigateBack)
                }
                .padding(.top,10)
                
                Spacer()
                
            }
            
        }
        .padding(.top,Constants.kHeight * 0.10)
        .frame(width: UIScreen.main.bounds.width, height: UIScreen.main.bounds.height)
        .background(.black)
        .navigationBarBackButtonHidden(false)
    }
        }else if horizontalSizeClass == .compact{
            GeometryReader { geometry in
        ZStack() {
            VStack() {
                Image(systemName: "exclamationmark.triangle")
//                    .resizable()
//                    .aspectRatio(contentMode: .fit)
//                    .foregroundColor(.yellow)
//                    .frame(width: 100,height: 100)
//                    .padding(.bottom,20)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .foregroundColor(.yellow)
                    .frame(width: 48.0,height: 48.0)
                    .padding(.bottom,10)
                
                
                Text("action_delete_profile_alert_confirmation")
//                    .foregroundColor(Color(ColorTheme.whiteLabel))
//                    .fontWeight(.bold)
//                    .font(.system(size: 24))
//                    .padding(.bottom,20)
//                    .multilineTextAlignment(.center)
                    .foregroundColor(Color(ColorPalette.ottOceanBlue))
                    .fontWeight(.bold)
                    .font(.system(size: 20))
                    .lineLimit(2)
                    .multilineTextAlignment(.center)
                    .padding(.bottom,20)
                    .padding(.leading,20)
                    .padding(.trailing,20)
                    .padding(.top,30)
                
                Text("action_delete_profile_alert")
//                    .foregroundColor(Color(ColorTheme.whiteLabel))
//                    .fontWeight(.bold)
//                    .font(.system(size: 22))
//                    .padding(.leading,20)
//                    .padding(.trailing,20)
//                    .padding(.bottom,80)
//                    .multilineTextAlignment(.leading)
//                    .lineLimit(3)
//                    .overlay(
//                        VStack {
//                            Spacer()
//                            Rectangle().frame(width: UIScreen.main.bounds.size.width -  50, height: 2)
//                                .foregroundColor(.white)
//
//
//
//                        }
//                    ).padding(.bottom,30)
                
                    .foregroundColor(Color(ColorTheme.whiteLabel))
                    .fontWeight(.bold)
                    .font(.system(size: 18))
                    .padding(.leading,5)
                    .padding(.trailing,5        )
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
                
                
                HStack {
                    Button(){
                        dismiss()
                    }label: {
                        Text("action_keep_profile")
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
                        buttonText: LocalizedStringKey("action_delete_profile"),
                        buttonColor: Color(ColorPalette.ottOceanBlue),
                        buttonBorderColor: Color(ColorPalette.ottOceanBlue),
                        buttonTextColor: .white,
                        width: Constants.kWidth * 0.40,
                        height: Constants.kHeight * 0.05,
                        onTapAction: {
                            deleteProfileViewModel.selectedUserId = getSelectedUserId
                             if(!deleteProfileViewModel.selectedUserId.isEmpty){
                              print("DeleteProfile viewModel Not Null ")
                              deleteProfileViewModel.callDeleteProfile(viewCallBack: {},viewErrorCallBack:{
                                 errorResponse in
                                  print(" error values \(errorResponse)")
                                })
                           }
                        }
                    )
                    
                    NavigationLink("", destination: SelectProfileView(), isActive: $deleteProfileViewModel.isNavigateBack)
                }
                
                Spacer()
                
            }
            
        }
        .padding(.top,120)
        .frame(width: UIScreen.main.bounds.width, height: UIScreen.main.bounds.height)
        .background(.black)
        .navigationBarBackButtonHidden(false)
    }
        }
}
}

struct DeleteProfileView_Previews: PreviewProvider {
    static var previews: some View {
        DeleteProfileView()
    }
}
