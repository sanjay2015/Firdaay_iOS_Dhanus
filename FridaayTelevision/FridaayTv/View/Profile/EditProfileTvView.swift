//
//  EditProfileTvView.swift
//  FridaayTv
//
//  Created by Uthiramoorthy Manickam on 19/10/23.
//

import SwiftUI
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
                .background(LinearGradient(
                    colors: [Color(ColorPalette.textfield_gradient_start), Color(ColorPalette.textfield_gradient_end)],
                    startPoint: .leading,
                    endPoint: .trailing
                ))
        }.padding(.leading,0)
    }
    
}

struct CheckBoxView: View {
    @Binding var checked: Bool
    var body: some View {
        Image(systemName: checked ? "square.fill" : "square.fill")
            .foregroundColor(checked ? Color(UIColor.systemBlue) : Color(ColorPalette.ott_palette_grey_500))
            .onTapGesture {
                self.checked.toggle()
            }
    }
}

// Define a custom toggle style to make our Toggle look like a checkbox
struct CheckboxToggleStyle: ToggleStyle {
  func makeBody(configuration: Self.Configuration) -> some View {
    HStack {
      Image(systemName: configuration.isOn ? "checkmark.square" : "square")
        .resizable()
        .frame(width: 24, height: 24)
        .onTapGesture { configuration.isOn.toggle() }
    }
  }
}


struct EditProfileTvView: View {
    
    @ObservedObject var addProfileViewModel: AddProfileViewModel = AddProfileViewModel()
    @ObservedObject var watchProfileViewModel: WatchProfileViewModel = WatchProfileViewModel()
    
    @State var getFilterValues = Filter(getSelectedImageUrl: "",getSelectedImageId: "")
    @State var isFromManageProfile = false
    @State var isOnChildrenRestrict = false
    @State var getImageUrl:String = ""
    @State var getKidsProfile:Bool = false
    @State var getProfileName:String = ""
    @State var finalProfileName:String = ""
    @State var isNavigateToDeleteProfile:Bool = false
    
    @State var getSelectedUserId = ""
    
    @State var isEmailEdit = false
    @State var isNavigateToChooseProfile = false
    @State private var checked = false
    @State var profileName:String = ""
    var body: some View {
        NavigationStack{
            ZStack(alignment: .top) {
                Color.black
                    .ignoresSafeArea()
                HStack {
                    VStack(alignment: .leading){
                        Text("Edit Profile")
                            .foregroundColor(.white)
                            .font(.system(size: 30,weight: .semibold))
                            .padding(.bottom,40)
                        Text("Select what you want to change")
                            .foregroundColor(.white)
                            .font(.system(size: 40,weight: .semibold))
                            .padding(.bottom,30)
                        TextField("Name", text: $addProfileViewModel.name)
                            .frame(width: Constants.kWidth*0.27, height: 80)
                            .background(LinearGradient(
                                colors: [Color(ColorPalette.textfield_gradient_start), Color(ColorPalette.textfield_gradient_end)],
                                startPoint: .leading,
                                endPoint: .trailing
                            ))
                            .cornerRadius(10.0)
                            .padding(.bottom, 40)
                        
//                        EmailTextFieldSignUp(
//                            placeholder: Text("Name").foregroundColor(Color(ColorPalette.ott_palette_grey_500)),
//                            text: $profileName
//                        ).padding(.all, 10)
//                            .frame(width: UIScreen.main.bounds.size.width * 0.27, height: 100, alignment: .leading)
//                        //                        .textFieldStyle(.plain)
//                            .background(LinearGradient(
//                                colors: [Color(ColorPalette.textfield_gradient_start), Color(ColorPalette.textfield_gradient_end)],
//                                startPoint: .leading,
//                                endPoint: .trailing
//                            ))
//                            .overlay(
//                                RoundedRectangle(cornerRadius: 5)
//                                    .stroke(isEmailEdit == true ? Color(ColorPalette.ottOceanBlue) : .clear, lineWidth: 5)
//                            )
//                        //                    .textContentType(.emailAddress)
//                            .cornerRadius(5)
//                            .multilineTextAlignment(.leading)
//                            .padding(.top, 15)
//                            .padding(.bottom, 40)
                        
                        HStack {
//                            CheckBoxView(checked: $checked)
                            Button(action: {
                                isOnChildrenRestrict.toggle()
                                print("Checkbox State >>>> \(isOnChildrenRestrict)")
                            }) {
                                            Image(systemName: isOnChildrenRestrict ? "checkmark.square" : "square")
                                        }
                            
//                                Toggle("", isOn: $isOnChildrenRestrict)
                            //                            .toggleStyle(CheckboxToggleStyle())
                            Spacer().frame(width: 50)
                            Text("For Children")
                        }
                        .padding(.bottom,40)
                        
                        
                        Button(action:{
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
                        }){
                            Text("Done")
                                .foregroundColor(.black.opacity(0.5))
                                .font(.system(size: 30,weight: .semibold))
                                .frame(width: UIScreen.main.bounds.size.width * 0.22, height: 35, alignment: .center)
                            //                        .padding(.horizontal, 100)
                            //                        .padding(.vertical, 12)
                            //                        .foregroundColor(Color(ColorPalette.ott_palette_grey_500))
                            //                        .overlay(
                            //                            RoundedRectangle(cornerRadius: 8)
                            //                                .stroke(Color(ColorPalette.ott_palette_grey_500), lineWidth: 2)
                            //                        )
                        }
                        .background(Color(ColorPalette.ottOceanBlue))
                        .cornerRadius(10)
                        .padding(.bottom,20)
                        .padding(.leading,5)
                        .navigationDestination(isPresented: $addProfileViewModel.isDoneProfileEdit){
                            ChooseProfileView()
                        }
                        
                        Button(action:{
                            isNavigateToDeleteProfile = true
                            print("Simulator width >>>> \(UIScreen.main.bounds.size.width)")
                        }){
                            Text("Delete Profile")
                                .foregroundColor(.black.opacity(0.5))
                                .font(.system(size: 30,weight: .semibold))
                                .frame(width: UIScreen.main.bounds.size.width * 0.22, height: 35, alignment: .center)
                            //                        .padding(.horizontal, 100)
                            //                        .padding(.vertical, 12)
                            //                                                .overlay(
                            //                                                    RoundedRectangle(cornerRadius: 8)
                            //                                                        .stroke(Color(ColorPalette.ott_palette_grey_500), lineWidth: 2)
                            //                                                )
                        }
                        .background(Color(ColorPalette.ottOceanBlue))
                        .cornerRadius(10)
                        .padding(.leading,5)
                        .navigationDestination(isPresented: $isNavigateToDeleteProfile){
                            DeleteProfileTvView(getSelectedUserId: getSelectedUserId)
                        }
                        Spacer()
                    }
                    Spacer()
                    VStack{
                        if(getFilterValues.getSelectedImageUrl.isEmpty){
                            Image(addProfileViewModel.icon)
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(width: UIScreen.main.bounds.height * 0.35,height: UIScreen.main.bounds.height * 0.35)
                                .foregroundColor(Color(ColorPalette.textfield_gradient_end))
                                .padding()
                                .background(Color(ColorPalette.textfield_gradient_end))
                                .clipShape(RoundedRectangle(cornerRadius: 10))
                        }else{
                            AsyncImage(url: URL(string: (getFilterValues.getSelectedImageUrl))){phase in
                                switch phase {
                                case .empty:
                                    CardShimmerChooseIcon()
                                        .clipShape(RoundedRectangle(cornerRadius: 6))
                                        .frame(width: UIScreen.main.bounds.height * 0.35,height: UIScreen.main.bounds.height * 0.35)
                  
                                    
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
                                        
                                @unknown default:
                                    EmptyView()
                                }
                            }
                        }
//                        .padding(.top,UIScreen.main.bounds.height*0.10)
//                        .padding(.bottom,50)
                        Button(action: {
                            isNavigateToChooseProfile = true
                        }){
                            Text("Change Icon")
                                .font(.system(size: 35))
                                .foregroundColor(.white)
                            //                            .padding(.bottom,80)
                        }
                        .padding(.bottom,20)
                        .navigationDestination(isPresented: $isNavigateToChooseProfile){
                            ChooseIconTvView( filterModel: Filter(getSelectedImageUrl: "", getSelectedImageId: ""))
                        }
                        Text(isFromManageProfile == true ? "\(addProfileViewModel.name)" : "")
                            .font(.system(size: 35,weight: .bold))
                            .foregroundColor(Color(ColorPalette.ott_palette_grey_500))
                            .padding(.bottom,20)
                        Text("en")
                            .font(.system(size: 35,weight: .bold))
                            .foregroundColor(Color(ColorPalette.ott_palette_grey_500))
                            .padding(.bottom,40)
                    }
                    .focusSection()
                    .padding(.trailing,UIScreen.main.bounds.width * 0.10)
                    .padding(.bottom,UIScreen.main.bounds.height * 0.10)
                }
            }
            .onAppear(){
                print("Entered Edit profile screen >>>> \(isFromManageProfile)>> \(getImageUrl)>>\(getKidsProfile)>>\(getProfileName)>>\(getSelectedUserId)")
                if(isFromManageProfile){
                    watchProfileViewModel.callWatchProfile(viewCallBack: {}, viewErrorCallBack: {
                        errorResponse in
                        print(" error values \(errorResponse)")
                    })
                }
                if(!getProfileName.isEmpty){
                    addProfileViewModel.name = getProfileName
                }
                print(" image url logo -> \(getImageUrl)")

                if(!getImageUrl.isEmpty){
                    getFilterValues.getSelectedImageUrl = getImageUrl
                }
                print(" kids profile toggle value -> \(getKidsProfile)")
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

struct EditProfileTvView_Previews: PreviewProvider {
    static var previews: some View {
        EditProfileTvView()
    }
}
