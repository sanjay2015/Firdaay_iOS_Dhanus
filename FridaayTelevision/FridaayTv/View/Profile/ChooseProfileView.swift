//
//  ChooseProfileView.swift
//  FridaayTv
//
//  Created by Uthiramoorthy Manickam on 26/10/23.
//

import SwiftUI
import FridaayOttCore

struct ChooseProfileView: View {
    @StateObject var profileViewModel: ProfileViewModel = ProfileViewModel()
    @ObservedObject var getUserDefaultModel: GetUserDefaultModel = GetUserDefaultModel()
    @State private var isNavigateToEditProfile = false
    @State private var isNavigateToLandingView = false
    @State private var isNavigateToManageProfile = false
    @State var getSelectedIcon = ""
    @State var getSelectedName = ""
    @State var getSelectedKidsProfile = false
    
    @State var sendImageUrl:String = ""
    @State var sendMemberID:String = ""
    @State var sendKidsProfile:Bool = false
    @State var sendProfileName:String = ""
    @State var getSelectedUserId: String = ""
    @State var focusedImageUrl: String = ""
    
    @State private var countValue:Int = 0
    @State private var currentIndex:Int = 0
    @FocusState private var isFocused:Int?
    @FocusState private var isFocusedProfileList: Bool
    
    var body: some View {
        NavigationStack{
            ZStack{
                Color.black
                    .ignoresSafeArea()
                HStack {
                    VStack(alignment: .leading){
                        Image("text_logo")
                            .resizable()
                            .frame(width: 200,height: 100)
                            .scaledToFit()
                        Text("Choose a Profile Icon")
                            .foregroundColor(.white)
                            .font(.system(size: 35))
                            .padding(.bottom,UIScreen.main.bounds.height*0.10)
                        ScrollView(showsIndicators: false){
                            VStack(alignment: .leading){
                                ForEach(profileViewModel.getProfileMemberItemList().indices, id: \.self) { index in
                                    if(profileViewModel.getProfileMemberItemList()[index] == "Add")
                                    {
                                        HStack {
                                            Button(action: {
                                                isNavigateToEditProfile = true
                                            }){
                                                HStack {
                                                    Image(systemName: "plus")
                                                        .resizable()
                                                        .aspectRatio(contentMode: .fit)
                                                        .frame(width: 46,height: 46)
                                                        .foregroundColor(.white)
                                                        .padding(.all,30)
                                                    //                                            .background(Color(ColorPalette.ott_palette_grey_600))
                                                        .clipShape(RoundedRectangle(cornerRadius: 6))
                                                    
                                                    Text("Add Profile")
                                                        .foregroundColor(currentIndex != isFocused ?.white.opacity(0.8) : .clear)
                                                        .font(.system(size: 30, weight: .semibold))
                                                }
                                                .frame(width: Constants.kWidth * 0.20)
                                            }
                                            
                                        }
                                        .padding(.top,10)
                                    }else{
                                        let item = profileViewModel.getProfileMemberItem(index: index)
                                        Button(action: {
                                            //isIconChoosed = true
                                            getUserDefaultModel.setMemberId(memberId: profileViewModel.getProfileMemberId(index: index))
                                            getSelectedIcon = item.icon ?? ""
                                            isNavigateToLandingView = true
                                            currentIndex = index

                                            printLog("Get Selected Item \(getSelectedIcon)")
                                        }){
                                            HStack(alignment: .center)
                                            {
                                                AsyncImage(url: URL(string: (item.icon ?? ""))){phase in
                                                    switch phase {
                                                    case .empty:
                                                        CardShimmerChooseIcon()
                                                            .clipShape(RoundedRectangle(cornerRadius: 6))
                                                            .frame(width: 100,height: 100)
                                                            .padding(.leading,10)
                                                        //                                                    .padding(.bottom,10)
                                                        
                                                    case .success(let image):
                                                        image
                                                            .resizable()
                                                            .aspectRatio(contentMode: .fit)
                                                            .frame(width: 100,height: 100)
                                                            .foregroundColor(.white)
                                                            .padding(.all,2)
                                                            .background(Color(ColorPalette.ott_palette_grey_600))
                                                            .clipShape(RoundedRectangle(cornerRadius: 6))
                                                        
                                                    case .failure:
                                                        CardShimmerChooseIcon()
                                                            .clipShape(RoundedRectangle(cornerRadius: 6))
                                                            .frame(width: 100,height: 100)
                                                            .padding(.leading,10)
                                                            .padding(.bottom,10)
                                                    @unknown default:
                                                        EmptyView()
                                                    }
                                                }
                                                
                                                if(item.name == "") {
                                                    Text("Fridaay")
                                                        .foregroundColor(.black.opacity(0.8))
                                                        .font(.system(size: 30,weight: .bold))
                                                        .lineLimit(1)
                                                }else{
                                                    Text("\(item.name ?? "")")
                                                        .foregroundColor(isFocused == index ?.white.opacity(0.8) : .clear)
                                                        .font(.system(size: 30,weight: .bold))
                                                        .lineLimit(1)
                                                    
                                                }
                                            }
                                            .frame(width: Constants.kWidth * 0.20)
                                        }
                                        .focused($isFocused,equals: index)
                                        .focused($isFocusedProfileList)
                                        .onChange(of: isFocused){ newvalue in
                                           
                                            if(newvalue == index)
                                            {
                                                currentIndex = newvalue ?? 0
                                                getSelectedIcon = item.icon ?? ""
                                                getSelectedName = item.name ?? ""
                                                getSelectedUserId = item.id ?? ""
                                                getSelectedKidsProfile = item.kids ?? false
                                                printLog("Focused Value \(newvalue ?? 0) >> \(isFocused ?? 0) >>  values currentIndex   \(currentIndex) >> index \(index)")
                                                printLog("Image URL index -> \(getSelectedIcon) >> Name -> \(getSelectedName)")
                                            }
                                        }
                                        .navigationDestination(isPresented: $isNavigateToLandingView, destination: {
                                            HomeTvView(getImageUrl: getSelectedIcon,getProfileName: getSelectedName)
                                        })
                                    }
                                }
                            }
                            .padding()
                        }
                        //                        .focused($foucsed)
                        //                        Image(systemName: "plus")
                        //                            .resizable()
                        //                            .scaledToFit()
                        //                            .frame(width: 80,height: 80)
                    }
                    .focusSection()
                    .padding(.leading,30)
                    .padding(.top,20)
                    Spacer()
//                    if(currentIndex == isFocused){
                        VStack(alignment: .center){
                            AsyncImage(url: URL(string: getSelectedIcon)){ phase in
                                switch phase {
                                case .empty:
                                    CardShimmerChooseIcon()
                                        .clipShape(RoundedRectangle(cornerRadius: 6))
                                        .frame(width: UIScreen.main.bounds.height * 0.35,height: UIScreen.main.bounds.height * 0.35)
                                        .padding(.leading,10)
                                    
                                case .success(let image):
                                    image
                                        .resizable()
                                        .aspectRatio(contentMode: .fill)
                                        .frame(width: UIScreen.main.bounds.height * 0.35,height: UIScreen.main.bounds.height * 0.35)
                                        .foregroundColor(.white)
                                        .padding(.all,2)
                                        .background(Color(ColorPalette.ott_palette_grey_600))
                                        .clipShape(RoundedRectangle(cornerRadius: 6))
                                    
                                case .failure:
                                    CardShimmerChooseIcon()
                                        .clipShape(RoundedRectangle(cornerRadius: 6))
                                        .frame(width: UIScreen.main.bounds.height * 0.35,height: UIScreen.main.bounds.height * 0.35)
                                        .padding(.leading,10)
                                        .padding(.bottom,10)
                                @unknown default:
                                    EmptyView()
                                }
                            }
                            
                            .padding(.top,UIScreen.main.bounds.height*0.10)
                            Text(getSelectedName)
                                .foregroundColor(.white)
                                .font(.system(size: 30,weight: .semibold))
                                .padding(.top,10)
                                .padding(.bottom,15)
                            Text("en")
                                .foregroundColor(.white)
                                .font(.system(size: 28,weight: .semibold))
                                .padding(.bottom,10)
                            Button(action: {
                                sendImageUrl = getSelectedIcon
                                sendProfileName = getSelectedName
                                sendMemberID = getSelectedUserId
                                sendKidsProfile = getSelectedKidsProfile
                                isNavigateToEditProfile = true
                            }){
                                Text("Edit")
                                    .foregroundColor(Color(ColorPalette.ott_palette_grey_500))
                                    .font(.system(size: 30,weight: .semibold))
                                //                            .padding(.bottom,20)
                            }
                            .navigationDestination(isPresented: $isNavigateToEditProfile){
                                EditProfileTvView(isFromManageProfile: true,getImageUrl: sendImageUrl,getKidsProfile: sendKidsProfile, getProfileName: sendProfileName,getSelectedUserId: getSelectedUserId)
                            }
                        }
                        .focusSection()
                        Spacer().frame(width: UIScreen.main.bounds.width * 0.10)

//                    }
                }
            }
        }
        .onAppear(){
           isFocusedProfileList = true
            currentIndex = 0
            if (!getUserDefaultModel.getToken().isEmpty){
                self.profileViewModel.callGetProfile(viewCallBack: {
                    countValue =  self.profileViewModel.getProfileMemberListCount()
                },viewErrorCallBack:{
                    errorResonse in
                    print(" error values \(errorResonse)")})
            }
        }
    }
}

struct ChooseProfileView_Previews: PreviewProvider {
    static var previews: some View {
        ChooseProfileView()
    }
}


struct CardShimmerChooseIcon : View {
    
    @State var show = false
    var center = (UIScreen.main.bounds.width / 2) + 110
    
    var body : some View{
        
        ZStack{
            
            //            Color.white.opacity(0.5)
            //                .frame(width: Constants.kWidth * 0.20,height: Constants.kHeight * 0.10)
            //                .cornerRadius(10)
            
            Rectangle()
                .fill(
                    
                    LinearGradient(gradient: .init(colors: [.clear,Color.gray.opacity(0.48),.clear]), startPoint: .top, endPoint: .bottom)
                )
                .rotationEffect(.init(degrees: 90))
                .offset(x: self.show ? center : -center)
                .frame(width: 100,height: 100)
        }
        .padding(.vertical,20)
        //        .padding(.horizontal)
        //        .padding(.top)
        .onAppear {
            
            withAnimation(Animation.linear.speed(0.10).delay(0).repeatForever(autoreverses: false)){
                
                self.show.toggle()
            }
        }
    }
}

