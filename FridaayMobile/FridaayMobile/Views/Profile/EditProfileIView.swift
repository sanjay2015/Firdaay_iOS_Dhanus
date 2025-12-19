//
//  EditProfileIView.swift
//  MobileOTT
//
//  Created by Uthiramoorthy Manickam on 28/08/23.
//

import SwiftUI
import FridaayOttCore

struct NameTextField: View {
    var placeholder: Text
    @Binding var text: String
    var editingChanged: (Bool)->() = { text in }
    var commit: ()->() = { }
    
    var body: some View {
        ZStack(alignment: .leading) {
            if text.isEmpty { placeholder }
            TextField("", text: $text, onEditingChanged: editingChanged, onCommit: commit)
        }
    }
    
}

struct EditProfileIView: View {
    
    @ObservedObject var addProfileViewModel: AddProfileViewModel = AddProfileViewModel()
    @ObservedObject var watchProfileViewModel: WatchProfileViewModel = WatchProfileViewModel()
    
    
    
    @State var isOnChildrenRestrict = false
    @State var isDeleteProfile = false
    @State var isDoneProfileEdit = false
    @State var isNavigateChooseIcon = false
    @State var isFromManageProfile = false
    @State var isShowDeleteOption = true
    @State var testNavTitle = false
    @State var getFilterValues = Filter(getSelectedImageUrl: "",getSelectedImageId: "")
    
    @State var getImageUrl:String = ""
    @State var getKidsProfile:Bool = false
    @State var getProfileName:String = ""
    @State var finalProfileName:String = ""
    
    @State var getSelectedUserId = ""
    @Environment(\.horizontalSizeClass) var horizontalSizeClass
    
    var body: some View {
        if UIDevice.current.userInterfaceIdiom == .pad {
            GeometryReader { geometry in
                ZStack(alignment: .top) {
                    Color.black.ignoresSafeArea()
                    VStack {
                        Spacer().frame(height: 20)
                        if(getFilterValues.getSelectedImageUrl.isEmpty){
                            Image(addProfileViewModel.icon)
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 100,height: 100)
                                .foregroundColor(Color(ColorPalette.textfield_gradient_end))
                                .padding()
                                .background(Color(ColorPalette.textfield_gradient_end))
                                .clipShape(RoundedRectangle(cornerRadius: 10))
                                .overlay(
                                    Button(action: {
                                        isNavigateChooseIcon = true
                                        getImageUrl = ""
                                    }) {
                                        Image(systemName: "square.and.pencil")
                                            .frame(width: 40,height: 40)
                                            .foregroundColor(.white)
                                        
                                            .background(Color(ColorPalette.ott_palette_grey_600))
                                            .clipShape(RoundedRectangle(cornerRadius: 5))
                                        
                                    }.offset(x: 55,y: 55)
                                )
                        }else{
                            //                    AsyncImage(url: URL(string: (getFilterValues.getSelectedImageUrl))) { phase in
                            //                        if let image =
                            //                            phase.image{
                            //                            image
                            //                                .resizable()
                            //                                .aspectRatio(contentMode: .fill)
                            //                                .frame(width: 130,height: 130)
                            //                                .foregroundColor(.white)
                            //                            //                                .padding()
                            //                                .background(Color(ColorPalette.textfield_gradient_end))
                            //                                .clipShape(RoundedRectangle(cornerRadius: 10))
                            //                                .overlay(
                            //                                    Button(action: {
                            //                                        isNavigateChooseIcon = true
                            //                                        testNavTitle = true
                            //                                        getImageUrl = ""
                            //                                    }) {
                            //                                        Image(systemName: "square.and.pencil")
                            //                                            .frame(width: 40,height: 40)
                            //                                            .foregroundColor(.white)
                            //
                            //                                            .background(Color(ColorPalette.ott_palette_grey_600))
                            //                                            .clipShape(RoundedRectangle(cornerRadius: 5))
                            //
                            //                                    }.offset(x: 55,y: 55)
                            //                                )
                            //
                            //                        }}
                            AsyncImage(url: URL(string: (getFilterValues.getSelectedImageUrl))){phase in
                                switch phase {
                                case .empty:
                                    CardShimmerProfileSelection()
                                        .clipShape(RoundedRectangle(cornerRadius: 6))
                                        .frame(width: 100,height: 100)
                                        .padding(.leading,10)
                                    //                                                    .padding(.bottom,10)
                                    
                                case .success(let image):
                                    //                                                CardShimmerProfileSelection()
                                    //                                                    .clipShape(RoundedRectangle(cornerRadius: 6))
                                    //                                                    .frame(width: 100,height: 140)
                                    //                                                    .padding(.leading,10)
                                    ////                                                    .padding(.bottom,10)
                                    //
                                    image
                                        .resizable()
                                        .aspectRatio(contentMode: .fit)
                                        .frame(width: 100,height: 100)
                                        .foregroundColor(.white)
                                        .padding(.all,2)
                                        .background(Color(ColorPalette.ott_palette_grey_600))
                                        .clipShape(RoundedRectangle(cornerRadius: 6))
                                        .overlay(
                                            Button(action: {
                                                isNavigateChooseIcon = true
                                                testNavTitle = true
                                                getImageUrl = ""
                                            }) {
                                                Image(systemName: "square.and.pencil")
                                                    .frame(width: 40,height: 40)
                                                    .foregroundColor(.white)
                                                
                                                    .background(Color(ColorPalette.ott_palette_grey_600))
                                                    .clipShape(RoundedRectangle(cornerRadius: 5))
                                                
                                            }.offset(x: 45,y: 45)
                                        )
                                    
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
                        }
                        
                        
                        
                        NavigationLink("", destination: ChooseIconUIView(filterModel: $getFilterValues),isActive: $isNavigateChooseIcon)
                        
                        
                        NameTextField(
                            placeholder: Text("action_profile_name").foregroundColor(Color(ColorPalette.ott_palette_grey_500)),
                            text: $addProfileViewModel.name
                        ).padding(.all, 10)
                        
                            .frame(width: UIScreen.main.bounds.size.width, height: 50, alignment: .leading)
                            .textFieldStyle(.plain)
                            .background(Color(ColorPalette.ott_palette_grey_600))
                            .textContentType(.emailAddress)
                            .cornerRadius(5)
                            .multilineTextAlignment(.leading)
                            .padding(.top, 30)
                            .padding(.bottom, 10)
                            .foregroundColor(.white)
                        
                        HStack {
                            VStack(alignment: .leading) {
                                Text("action_children_profile")
                                    .foregroundColor(.white)
                                    .bold()
                                    .font(.system(size: 16))
                                Text("action_children_restriction")
                                    .foregroundColor(.white)
                                    .bold()
                                    .font(.system(size: 16))
                                    .padding(.top,1)
                                    .lineLimit(4)
                            }
                            .padding(.leading,15)
                            .padding(.top,15)
                            .padding(.bottom,15)
                            Spacer()
                            Toggle("", isOn: $isOnChildrenRestrict)
                                .frame(width: 20)
                                .padding(.trailing,30)
                            
                        }
                        //                .clipShape(RoundedRectangle(cornerRadius: 10))
                        .background(Color(ColorPalette.ott_palette_grey_600))
                        .cornerRadius(5)
                        .padding(.bottom,15)
//                        .padding()
                        
                        
                        OttButtonView(
                            buttonText: LocalizedStringKey("action_button_done"),
                            buttonColor: Color(ColorPalette.ottOceanBlue),
                            buttonBorderColor: Color(ColorPalette.ottOceanBlue),
                            buttonTextColor: .white,
                            width: Constants.kWidth,
                            height: Constants.kHeight * 0.04,
                            textSize: 20,
                            onTapAction: {
                                addProfileViewModel.icon = getFilterValues.getSelectedImageId
                                if(isOnChildrenRestrict){
                                    addProfileViewModel.kids = "true"
                                }else{
                                    addProfileViewModel.kids = "false"
                                }
                                
                                print("value of Manage profile --> \(isFromManageProfile)")
                                if(isFromManageProfile){
                                    addProfileViewModel.callEditProfile(viewCallBack: {},viewErrorCallBack:{
                                        errorResponse in
                                    })
                                }else{
                                    addProfileViewModel.callAddProfile(viewCallBack: {},viewErrorCallBack:{
                                        errorResponse in
                                    })
                                }
                            }
                        )
                        .padding(.top,20)
                        
                        NavigationLink("", destination: SelectProfileView(),isActive: $addProfileViewModel.isDoneProfileEdit)
                        Spacer()
                        if(isShowDeleteOption){
                            Button(action: {
                                isDeleteProfile = true
                            }){
                                Text("action_delete_profile")
                                    .fontWeight(.bold)
                                    .frame(width: Constants.kWidth,height: Constants.kHeight * 0.05)
                                
                                //                        .padding(.horizontal, 100)
                                //                        .padding(.vertical, 12)
                                    .foregroundColor(Color(ColorPalette.ott_palette_grey_500))
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 5)
                                            .stroke(Color.white, lineWidth: 2)
                                    )
                            }
                        }
                        NavigationLink("", destination: DeleteProfileView(getSelectedUserId: getSelectedUserId),isActive: $isDeleteProfile)
                    }
                }
                .navigationBarTitle("Edit Profile")
                .navigationBarBackButtonHidden(false)
                .navigationBarHidden(false)
                .onAppear(){
                    print("Entered Edit profile screen >>>> \(isFromManageProfile)")
                    if(isFromManageProfile){
                        watchProfileViewModel.callWatchProfile(viewCallBack: {}, viewErrorCallBack: {
                            errorResponse in
                            print(" error values \(errorResponse)")
                        })
                    }
                    if(!getProfileName.isEmpty){
                        addProfileViewModel.name = getProfileName
                    }
                    print(" image url logo \(getImageUrl)")
                    
                    if(!getImageUrl.isEmpty){
                        getFilterValues.getSelectedImageUrl = getImageUrl
                    }
                    print(" kids profile toggle value\(getKidsProfile)")
                    if(getKidsProfile){
                        isOnChildrenRestrict = true
                        addProfileViewModel.kids = "true"
                    }else{
                        isOnChildrenRestrict = false
                        addProfileViewModel.kids = "false"
                    }
                }
            }
        }else if horizontalSizeClass == .compact{
            GeometryReader { geometry in
                ZStack(alignment: .top) {
                    Color.black.ignoresSafeArea()
                    VStack {
                        Spacer().frame(height: 20)
                        if(getFilterValues.getSelectedImageUrl.isEmpty){
                            Image(addProfileViewModel.icon)
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 100,height: 100)
                                .foregroundColor(Color(ColorPalette.textfield_gradient_end))
                                .padding()
                                .background(Color(ColorPalette.textfield_gradient_end))
                                .clipShape(RoundedRectangle(cornerRadius: 10))
                                .overlay(
                                    Button(action: {
                                        isNavigateChooseIcon = true
                                        getImageUrl = ""
                                    }) {
                                        Image(systemName: "square.and.pencil")
                                            .frame(width: 40,height: 40)
                                            .foregroundColor(.white)
                                        
                                            .background(Color(ColorPalette.ott_palette_grey_600))
                                            .clipShape(RoundedRectangle(cornerRadius: 5))
                                        
                                    }.offset(x: 55,y: 55)
                                )
                        }else{
                            //                    AsyncImage(url: URL(string: (getFilterValues.getSelectedImageUrl))) { phase in
                            //                        if let image =
                            //                            phase.image{
                            //                            image
                            //                                .resizable()
                            //                                .aspectRatio(contentMode: .fill)
                            //                                .frame(width: 130,height: 130)
                            //                                .foregroundColor(.white)
                            //                            //                                .padding()
                            //                                .background(Color(ColorPalette.textfield_gradient_end))
                            //                                .clipShape(RoundedRectangle(cornerRadius: 10))
                            //                                .overlay(
                            //                                    Button(action: {
                            //                                        isNavigateChooseIcon = true
                            //                                        testNavTitle = true
                            //                                        getImageUrl = ""
                            //                                    }) {
                            //                                        Image(systemName: "square.and.pencil")
                            //                                            .frame(width: 40,height: 40)
                            //                                            .foregroundColor(.white)
                            //
                            //                                            .background(Color(ColorPalette.ott_palette_grey_600))
                            //                                            .clipShape(RoundedRectangle(cornerRadius: 5))
                            //
                            //                                    }.offset(x: 55,y: 55)
                            //                                )
                            //
                            //                        }}
                            AsyncImage(url: URL(string: (getFilterValues.getSelectedImageUrl))){phase in
                                switch phase {
                                case .empty:
                                    CardShimmerProfileSelection()
                                        .clipShape(RoundedRectangle(cornerRadius: 6))
                                        .frame(width: 100,height: 100)
                                        .padding(.leading,10)
                                    //                                                    .padding(.bottom,10)
                                    
                                case .success(let image):
                                    //                                                CardShimmerProfileSelection()
                                    //                                                    .clipShape(RoundedRectangle(cornerRadius: 6))
                                    //                                                    .frame(width: 100,height: 140)
                                    //                                                    .padding(.leading,10)
                                    ////                                                    .padding(.bottom,10)
                                    //
                                    image
                                        .resizable()
                                        .aspectRatio(contentMode: .fit)
                                        .frame(width: 100,height: 100)
                                        .foregroundColor(.white)
                                        .padding(.all,2)
                                        .background(Color(ColorPalette.ott_palette_grey_600))
                                        .clipShape(RoundedRectangle(cornerRadius: 6))
                                        .overlay(
                                            Button(action: {
                                                isNavigateChooseIcon = true
                                                testNavTitle = true
                                                getImageUrl = ""
                                            }) {
                                                Image(systemName: "square.and.pencil")
                                                    .frame(width: 40,height: 40)
                                                    .foregroundColor(.white)
                                                
                                                    .background(Color(ColorPalette.ott_palette_grey_600))
                                                    .clipShape(RoundedRectangle(cornerRadius: 5))
                                                
                                            }.offset(x: 45,y: 45)
                                        )
                                    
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
                        }
                        
                        
                        
                        NavigationLink("", destination: ChooseIconUIView(filterModel: $getFilterValues),isActive: $isNavigateChooseIcon)
                        
                        
                        NameTextField(
                            placeholder: Text("action_profile_name").foregroundColor(Color(ColorPalette.ott_palette_grey_500)),
                            text: $addProfileViewModel.name
                        ).padding(.all, 10)
                        
                            .frame(width: UIScreen.main.bounds.size.width - 150, height: 50, alignment: .leading)
                            .textFieldStyle(.plain)
                            .background(Color(ColorPalette.ott_palette_grey_600))
                            .textContentType(.emailAddress)
                            .cornerRadius(5)
                            .multilineTextAlignment(.leading)
                            .padding(.top, 15)
                            .padding(.bottom, 10)
                            .foregroundColor(.white)
                        
                        HStack {
                            VStack(alignment: .leading) {
                                Text("action_children_profile")
                                    .foregroundColor(.white)
                                    .bold()
                                    .font(.system(size: 16))
                                Text("action_children_restriction")
                                    .foregroundColor(.white)
                                    .bold()
                                    .font(.system(size: 16))
                                    .padding(.top,1)
                                    .lineLimit(4)
                            }
                            .padding(.leading,15)
                            .padding(.top,15)
                            .padding(.bottom,15)
                            Spacer()
                            Toggle("", isOn: $isOnChildrenRestrict)
                                .frame(width: 20)
                                .padding(.trailing,30)
                            
                        }
                        //                .clipShape(RoundedRectangle(cornerRadius: 10))
                        .background(Color(ColorPalette.ott_palette_grey_600))
                        .cornerRadius(5)
                        .padding(.bottom,15)
                        .padding()
                        
                        
                        OttButtonView(
                            buttonText: LocalizedStringKey("action_button_done"),
                            buttonColor: Color(ColorPalette.ottOceanBlue),
                            buttonBorderColor: Color(ColorPalette.ottOceanBlue),
                            buttonTextColor: .white,
                            width: Constants.kWidth * 0.90,
                            height: Constants.kHeight * 0.06,
                            onTapAction: {
                                addProfileViewModel.icon = getFilterValues.getSelectedImageId
                                if(isOnChildrenRestrict){
                                    addProfileViewModel.kids = "true"
                                }else{
                                    addProfileViewModel.kids = "false"
                                }
                                
                                print("value of Manage profile --> \(isFromManageProfile)")
                                if(isFromManageProfile){
                                    addProfileViewModel.callEditProfile(viewCallBack: {},viewErrorCallBack:{
                                        errorResponse in
                                    })
                                }else{
                                    addProfileViewModel.callAddProfile(viewCallBack: {},viewErrorCallBack:{
                                        errorResponse in
                                    })
                                }
                            }
                        )
                        
                        NavigationLink("", destination: SelectProfileView(),isActive: $addProfileViewModel.isDoneProfileEdit)
                        Spacer()
                        if(isShowDeleteOption){
                            Button(action: {
                                isDeleteProfile = true
                            }){
                                Text("action_delete_profile")
                                    .fontWeight(.bold)
                                    .frame(width: Constants.kWidth,height: Constants.kHeight * 0.05)
                                
                                //                        .padding(.horizontal, 100)
                                //                        .padding(.vertical, 12)
                                    .foregroundColor(Color(ColorPalette.ott_palette_grey_500))
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 5)
                                            .stroke(Color.white, lineWidth: 2)
                                    )
                            }
                        }
                        NavigationLink("", destination: DeleteProfileView(getSelectedUserId: getSelectedUserId),isActive: $isDeleteProfile)
                    }
                }
                .navigationBarTitle("Edit Profile")
                .navigationBarBackButtonHidden(false)
                .navigationBarHidden(false)
                .onAppear(){
                    print("Entered Edit profile screen >>>> \(isFromManageProfile)")
                    if(isFromManageProfile){
                        watchProfileViewModel.callWatchProfile(viewCallBack: {}, viewErrorCallBack: {
                            errorResponse in
                            print(" error values \(errorResponse)")
                        })
                    }
                    if(!getProfileName.isEmpty){
                        addProfileViewModel.name = getProfileName
                    }
                    print(" image url logo \(getImageUrl)")
                    
                    if(!getImageUrl.isEmpty){
                        getFilterValues.getSelectedImageUrl = getImageUrl
                    }
                    print(" kids profile toggle value\(getKidsProfile)")
                    if(getKidsProfile){
                        isOnChildrenRestrict = true
                        addProfileViewModel.kids = "true"
                    }else{
                        isOnChildrenRestrict = false
                        addProfileViewModel.kids = "false"
                    }
                }
            }
        }
    }
}


struct EditProfileIView_Previews: PreviewProvider {
    static var previews: some View {
        EditProfileIView()
    }
}
