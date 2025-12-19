//
//  DeleteProfileTvView.swift
//  FridaayTv
//
//  Created by Inovatrik on 14/02/24.
//

import SwiftUI
import FridaayOttCore

struct DeleteProfileTvView: View {
    @Environment(\.dismiss) var dismiss
    
    @State var getSelectedUserId: String = ""
    
    @ObservedObject var deleteProfileViewModel: DeleteProfileViewModel = DeleteProfileViewModel()
    
    var body: some View {
        NavigationStack{
            ZStack() {
                VStack(alignment: .trailing){
                    HStack(alignment: .top) {
                        Image(systemName: "exclamationmark.triangle")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .foregroundColor(.yellow)
                            .frame(width: 200,height: 300)
                            .padding(.bottom,10)
                        
                        VStack(alignment: .leading) {
                            Text("Are you sure you want to delete profile?")
                                .foregroundColor(Color(ColorPalette.ottOceanBlue))
                                .fontWeight(.bold)
                                .font(.system(size: 50))
                                .lineLimit(2)
                                .multilineTextAlignment(.leading)
                                .padding(.bottom,20)
                                .padding(.trailing,20)
                                .padding(.top,30)
                            
                            Text("This profiles history will be gone forever, and you won't be able to access it again")
                                .foregroundColor(Color(ColorTheme.whiteLabel))
                                .fontWeight(.bold)
                                .font(.system(size: 50))
                                .padding(.leading,5)
                                .padding(.trailing,5        )
                                .padding(.bottom,Constants.kHeight * 0.10)
                                .multilineTextAlignment(.leading)
                                .lineLimit(3)
                                .overlay(
                                    VStack {
                                        Spacer()
                                        Rectangle().frame(width: Constants.kWidth * 0.80, height: 2)
                                            .foregroundColor(.white)
                                            .padding(.trailing,Constants.kWidth * 0.12)
                                    }
                                )
                        }
                    }
                    .padding(.bottom,Constants.kHeight * 0.08)
                    
                    HStack {
                        Button(){
                            dismiss()
                        }label: {
                            Text("Keep Profile")
                                .fontWeight(.bold)
                                .font(.system(size: 28))
                                .padding(.horizontal, 20)
                                .padding(.vertical, 14)
                                .foregroundColor(.white)
                        }
                        
                        OttButtonTvView(
                            buttonText: LocalizedStringKey("Delete Profile"),
                            buttonColor: Color(ColorPalette.ottOceanBlue),
                            buttonBorderColor: .clear,
                            buttonTextColor: .white,
                            width: Constants.kWidth * 0.15,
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
                        .navigationDestination(isPresented: $deleteProfileViewModel.isNavigateBack, destination: {
                            ChooseProfileView()
                        })
                    }
                    
                    Spacer()
                    
                }
                
            }
        }
        .padding(.top,Constants.kHeight * 0.12)
        .padding(.leading,Constants.kWidth * 0.07)
        .padding(.trailing,Constants.kWidth * 0.07)
        .background(.black)
        .navigationBarBackButtonHidden(false)
    }
}

#Preview {
    DeleteProfileTvView()
}
