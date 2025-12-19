//
//  ChooseIconTvView.swift
//  FridaayTv
//
//  Created by Inovatrik on 09/11/23.
//

import SwiftUI
import FridaayOttCore

struct ChooseIconTvView: View {
    @Environment(\.presentationMode) var presentationMode
    @ObservedObject var chooseIconViewModel: ChooseIconViewModel = ChooseIconViewModel()
    var onDismiss: ((_ model: Filter) -> Void)?
    @State var filterModel: Filter
//    @Binding var filterModel: Filter
    
    @State private var isIconChoosed = false
    @State var getSelectedImageUrl:String = ""
    @State var getSelectedImageId:String = ""
    @State var isNavigateToSelectProfile: Bool = false
    let rows = [
        GridItem(.fixed(300)),
        GridItem(.fixed(300)),
    ]
    var body: some View {
        NavigationStack{
        ZStack{
            Color.black
                .ignoresSafeArea()
            VStack{
                ScrollView(showsIndicators: false){
                    LazyHGrid(rows: rows) {
                        ForEach(chooseIconViewModel.getChooseProfileIconslist().indices, id: \.self) { indexUrl in
                            Button(action: {
                                getSelectedImageUrl = chooseIconViewModel.getChooseProfileIconsIcon(index: indexUrl)
                                getSelectedImageId = chooseIconViewModel.getChooseProfileIconsId(index: indexUrl)
                                filterModel = Filter(getSelectedImageUrl: getSelectedImageUrl,getSelectedImageId: getSelectedImageId)
                                onDismiss?(filterModel)
                                isNavigateToSelectProfile = true
//                                self.presentationMode.wrappedValue.dismiss()
                                
                                print("Selected Image url >>>> \(getSelectedImageUrl) >>> ID >>>> \(getSelectedImageId)")
                            }){
                                AsyncImage(url: URL(string: chooseIconViewModel.getChooseProfileIconsIcon(index: indexUrl))){phase in
                                    switch phase {
                                    case .empty:
                                        CardShimmerChooseIcon()
                                            .clipShape(RoundedRectangle(cornerRadius: 6))
                                            .frame(width: 100,height: 100)
                                            .padding(.leading,10)
                                        
                                    case .success(let image):
                                        image
                                            .resizable()
                                            .aspectRatio(contentMode: .fit)
                                            .frame(width: 250,height: 250)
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
                            }
                            .navigationDestination(isPresented: $isNavigateToSelectProfile, destination: {
                                EditProfileTvView(getFilterValues: Filter(getSelectedImageUrl: "\(getSelectedImageUrl)",getSelectedImageId: "\(getSelectedImageId)"))
                            })
                        }
                    } .padding(.leading,40)
                        .padding(.trailing,40)
                }
                //                .padding(.top,50)
                .frame(width: Constants.kWidth)
            }
        }
    }
        .navigationTitle("Choose Icon")
        .onAppear(){
            chooseIconViewModel.callChooseProfileIcon(viewCallBack: {},viewErrorCallBack:{
                errorResponse in
            })
        }
    }
}

#Preview {
    ChooseIconTvView(filterModel: Filter(getSelectedImageUrl: "", getSelectedImageId: ""))
}
