//
//  ManageProfileView.swift
//  FridaayMobile
//
//  Created by Uthiramoorthy Manickam on 13/09/23.
//

import SwiftUI
import FridaayOttCore

struct ManageProfileView: View {
    @ObservedObject var profileViewModel: ProfileViewModel = ProfileViewModel()
    @ObservedObject var getUserDefaultModel: GetUserDefaultModel = GetUserDefaultModel()
    
    
    
    @State private var isNavigateToEditProfile = false
    @State private var isNavigateEditProfile = false
    @State private var isNavigateToLandingView = false
    
    @State var getSelectedUserId: String = ""
    
    @State var sendImageUrl:String = ""
    @State var sendMemberID:String = ""
    @State var sendKidsProfile:Bool = false
    @State var sendProfileName:String = ""
    @Environment(\.horizontalSizeClass) var horizontalSizeClass
    
    var body: some View {
        if UIDevice.current.userInterfaceIdiom == .pad {
            GeometryReader { geometry in
                ZStack(alignment: .top) {
                    Color.black
                        .ignoresSafeArea()
                    VStack{
                        Text("action_whos_watching")
                            .foregroundColor(.white.opacity(0.8))
                            .padding(.top,Constants.kHeight * 0.17)
                            .font(.system(size: 24, weight: .semibold))
                            .padding(.bottom,40)
                        
                        ScrollView{
                            LazyVGrid(columns: [
                                GridItem(.flexible(minimum: 50, maximum: 150),spacing: 0),
                                GridItem(.flexible(minimum: 50, maximum: 150),spacing: 0),
                                
                            ], spacing: 30) {
                                ForEach(profileViewModel.getProfileMemberItemList().indices, id: \.self) { index in
                                    if(profileViewModel.getProfileMemberItemList()[index] == "Add")
                                    {
                                        VStack {
                                            Button(action: {
                                                //                                                            isNavigateToEditProfile = true
                                            }){
                                                Image(systemName: "plus")
                                                    .resizable()
                                                    .aspectRatio(contentMode: .fit)
                                                    .frame(width: 46,height: 46)
                                                    .foregroundColor(.white)
                                                    .padding(.all,30)
                                                    .background(Color(ColorPalette.ott_palette_grey_600))
                                                    .clipShape(RoundedRectangle(cornerRadius: 6))
                                            }
                                            Text("action_add_profile")
                                                .foregroundColor(.white.opacity(0.8))
                                            //                                            .padding(.top,10)
                                                .font(.system(size: 14, weight: .semibold))
                                        }
                                    }else{
                                        let item = profileViewModel.getProfileMemberItem(index: index)
                                        Button(action: {
                                            sendImageUrl = item.icon ?? ""
                                            sendMemberID = item.id ?? ""
                                            sendProfileName = item.name ?? ""
                                            sendKidsProfile = item.kids ?? false
                                            getUserDefaultModel.setMemberId(memberId: sendMemberID)
                                            print("Image >>> \(sendImageUrl) \r\n name >>> \(sendProfileName) \r\n kids >>> \(sendKidsProfile) \r\n memberId >>> \(sendMemberID)")
                                            isNavigateEditProfile = true
                                            getSelectedUserId = profileViewModel.getProfileMemberId(index: index)
                                        }){
                                            VStack(alignment: .center)
                                            {
                                                //                                            AsyncImage(url: URL(string: (item.icon ?? ""))) { phase in
                                                //                                                if let image =
                                                //                                                    phase.image{
                                                //                                                    image
                                                //                                                        .resizable()
                                                //                                                        .aspectRatio(contentMode: .fit)
                                                //                                                        .frame(width: 100,height: 100)
                                                //                                                        .foregroundColor(.white)
                                                //                                                        .padding(.all,2)
                                                //                                                        .background(Color(ColorPalette.ott_palette_grey_600))
                                                //                                                        .clipShape(RoundedRectangle(cornerRadius: 6))
                                                //
                                                //                                                }
                                                //                                                else if phase.error != nil{
                                                //                                                    Text("Couldn't load image")
                                                //                                                        .foregroundColor(.white)
                                                //                                                }
                                                //                                                else{
                                                //
                                                //                                                    ProgressView()
                                                //                                                }
                                                //                                            }
                                                AsyncImage(url: URL(string: (item.icon ?? ""))){phase in
                                                    switch phase {
                                                    case .empty:
                                                        CardShimmerProfileSelection()
                                                            .clipShape(RoundedRectangle(cornerRadius: 6))
                                                            .frame(width: 100,height: 100)
                                                            .padding(.leading,10)
                                                        //                                                    .padding(.bottom,10)
                                                        
                                                    case .success(let image):
                                                        //                                                    CardShimmerProfileSelection()
                                                        //                                                        .clipShape(RoundedRectangle(cornerRadius: 6))
                                                        //                                                        .frame(width: 100,height: 140)
                                                        //                                                        .padding(.leading,10)
                                                        ////                                                        .padding(.bottom,10)
                                                        
                                                        image
                                                            .resizable()
                                                            .aspectRatio(contentMode: .fit)
                                                            .frame(width: 100,height: 100)
                                                            .foregroundColor(.white)
                                                            .padding(.all,2)
                                                            .background(Color(ColorPalette.ott_palette_grey_600))
                                                            .clipShape(RoundedRectangle(cornerRadius: 6))
                                                        
                                                    case .failure:
                                                        CardShimmerProfileSelection()
                                                            .clipShape(RoundedRectangle(cornerRadius: 6))
                                                            .frame(width: 100,height: 100)
                                                            .padding(.leading,10)
                                                            .padding(.bottom,10)
                                                    @unknown default:
                                                        EmptyView()
                                                    }
                                                }
                                                Text("\(item.name ?? "")")
                                                    .foregroundColor(.white.opacity(0.8))
                                                    .font(.system(size: 14,weight: .semibold))
                                                    .lineLimit(1)
                                                
                                            }
                                            .overlay(
                                                Image(systemName: "pencil")
                                                    .resizable()
                                                    .scaledToFit()
                                                    .frame(width: 50,height: 50)
                                                    .foregroundColor(.white)
                                                    .padding(.all,30)
                                                    .background(.black.opacity(0.5))
                                                //                                            .clipShape(RoundedRectangle(cornerRadius: 5))
                                                    .padding(.bottom,25)
                                            )
                                            
                                            NavigationLink("", destination: EditProfileIView(isFromManageProfile: true,getImageUrl: sendImageUrl,getKidsProfile: sendKidsProfile, getProfileName: sendProfileName,getSelectedUserId: getSelectedUserId),isActive: $isNavigateEditProfile)
                                        }
                                    }
                                    
                                }
                                
                                
                            }
                        }
                        
                        //                    NavigationLink("", destination: LandingUIView(),isActive: $isNavigateToLandingView)
                        
                    }
                }
                .navigationBarHidden(false)
                .navigationTitle("Manage Profile")
                .onAppear(){
                    //                if (!getUserDefaultModel.getToken().isEmpty){
                    print("Manage Profile View Init State \(getUserDefaultModel.getToken())")
                    profileViewModel.callGetProfile(viewCallBack: {},viewErrorCallBack:{
                        errorResonse in
                        print(" error values \(errorResonse)")})
                    //                }
                }
            }
        }else if horizontalSizeClass == .compact{
            GeometryReader { geometry in
                ZStack(alignment: .top) {
                    Color.black
                        .ignoresSafeArea()
                    VStack{
                        Text("action_whos_watching")
                            .foregroundColor(.white.opacity(0.8))
                            .padding(.top,40)
                            .font(.system(size: 18, weight: .semibold))
                            .padding(.bottom,40)
                        
                        ScrollView{
                            LazyVGrid(columns: [
                                GridItem(.flexible(minimum: 50, maximum: 150),spacing: 0),
                                GridItem(.flexible(minimum: 50, maximum: 150),spacing: 0),
                                
                            ], spacing: 30) {
                                ForEach(profileViewModel.getProfileMemberItemList().indices, id: \.self) { index in
                                    if(profileViewModel.getProfileMemberItemList()[index] == "Add")
                                    {
                                        VStack {
                                            Button(action: {
                                                //                                                            isNavigateToEditProfile = true
                                            }){
                                                Image(systemName: "plus")
                                                    .resizable()
                                                    .aspectRatio(contentMode: .fit)
                                                    .frame(width: 46,height: 46)
                                                    .foregroundColor(.white)
                                                    .padding(.all,30)
                                                    .background(Color(ColorPalette.ott_palette_grey_600))
                                                    .clipShape(RoundedRectangle(cornerRadius: 6))
                                            }
                                            Text("action_add_profile")
                                                .foregroundColor(.white.opacity(0.8))
                                            //                                            .padding(.top,10)
                                                .font(.system(size: 14, weight: .semibold))
                                        }
                                    }else{
                                        let item = profileViewModel.getProfileMemberItem(index: index)
                                        Button(action: {
                                            sendImageUrl = item.icon ?? ""
                                            sendMemberID = item.id ?? ""
                                            sendProfileName = item.name ?? ""
                                            sendKidsProfile = item.kids ?? false
                                            getUserDefaultModel.setMemberId(memberId: sendMemberID)
                                            print("Image >>> \(sendImageUrl) \r\n name >>> \(sendProfileName) \r\n kids >>> \(sendKidsProfile) \r\n memberId >>> \(sendMemberID)")
                                            isNavigateEditProfile = true
                                            getSelectedUserId = profileViewModel.getProfileMemberId(index: index)
                                        }){
                                            VStack(alignment: .center)
                                            {
                                                //                                            AsyncImage(url: URL(string: (item.icon ?? ""))) { phase in
                                                //                                                if let image =
                                                //                                                    phase.image{
                                                //                                                    image
                                                //                                                        .resizable()
                                                //                                                        .aspectRatio(contentMode: .fit)
                                                //                                                        .frame(width: 100,height: 100)
                                                //                                                        .foregroundColor(.white)
                                                //                                                        .padding(.all,2)
                                                //                                                        .background(Color(ColorPalette.ott_palette_grey_600))
                                                //                                                        .clipShape(RoundedRectangle(cornerRadius: 6))
                                                //
                                                //                                                }
                                                //                                                else if phase.error != nil{
                                                //                                                    Text("Couldn't load image")
                                                //                                                        .foregroundColor(.white)
                                                //                                                }
                                                //                                                else{
                                                //
                                                //                                                    ProgressView()
                                                //                                                }
                                                //                                            }
                                                AsyncImage(url: URL(string: (item.icon ?? ""))){phase in
                                                    switch phase {
                                                    case .empty:
                                                        CardShimmerProfileSelection()
                                                            .clipShape(RoundedRectangle(cornerRadius: 6))
                                                            .frame(width: 100,height: 100)
                                                            .padding(.leading,10)
                                                        //                                                    .padding(.bottom,10)
                                                        
                                                    case .success(let image):
                                                        //                                                    CardShimmerProfileSelection()
                                                        //                                                        .clipShape(RoundedRectangle(cornerRadius: 6))
                                                        //                                                        .frame(width: 100,height: 140)
                                                        //                                                        .padding(.leading,10)
                                                        ////                                                        .padding(.bottom,10)
                                                        
                                                        image
                                                            .resizable()
                                                            .aspectRatio(contentMode: .fit)
                                                            .frame(width: 100,height: 100)
                                                            .foregroundColor(.white)
                                                            .padding(.all,2)
                                                            .background(Color(ColorPalette.ott_palette_grey_600))
                                                            .clipShape(RoundedRectangle(cornerRadius: 6))
                                                        
                                                    case .failure:
                                                        CardShimmerProfileSelection()
                                                            .clipShape(RoundedRectangle(cornerRadius: 6))
                                                            .frame(width: 100,height: 100)
                                                            .padding(.leading,10)
                                                            .padding(.bottom,10)
                                                    @unknown default:
                                                        EmptyView()
                                                    }
                                                }
                                                Text("\(item.name ?? "")")
                                                    .foregroundColor(.white.opacity(0.8))
                                                    .font(.system(size: 14,weight: .semibold))
                                                    .lineLimit(1)
                                                
                                            }
                                            .overlay(
                                                Image(systemName: "pencil")
                                                    .resizable()
                                                    .scaledToFit()
                                                    .frame(width: 50,height: 50)
                                                    .foregroundColor(.white)
                                                    .padding(.all,30)
                                                    .background(.black.opacity(0.5))
                                                //                                            .clipShape(RoundedRectangle(cornerRadius: 5))
                                                    .padding(.bottom,25)
                                            )
                                            
                                            NavigationLink("", destination: EditProfileIView(isFromManageProfile: true,getImageUrl: sendImageUrl,getKidsProfile: sendKidsProfile, getProfileName: sendProfileName,getSelectedUserId: getSelectedUserId),isActive: $isNavigateEditProfile)
                                        }
                                    }
                                    
                                }
                                
                                
                            }
                        }
                        
                        //                    NavigationLink("", destination: LandingUIView(),isActive: $isNavigateToLandingView)
                        
                    }
                }
            }
            .navigationBarHidden(false)
            .navigationTitle("Manage Profile")
            .onAppear(){
                //                if (!getUserDefaultModel.getToken().isEmpty){
                print("Manage Profile View Init State \(getUserDefaultModel.getToken())")
                profileViewModel.callGetProfile(viewCallBack: {},viewErrorCallBack:{
                    errorResonse in
                    print(" error values \(errorResonse)")})
                //                }
            }
        }
    }
}


struct ManageProfileView_Previews: PreviewProvider {
    static var previews: some View {
        ManageProfileView()
    }
}
