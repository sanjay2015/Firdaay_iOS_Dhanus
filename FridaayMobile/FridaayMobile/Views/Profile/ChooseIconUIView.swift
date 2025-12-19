//
//  ChooseIconUIView.swift
//  MobileOTT
//
//  Created by Uthiramoorthy Manickam on 29/08/23.
//

import SwiftUI
import FridaayOttCore

struct ChooseIconUIView: View {
    @Environment(\.presentationMode) var presentationMode
    var onDismiss: ((_ model: Filter) -> Void)?

    @ObservedObject var chooseIconViewModel: ChooseIconViewModel = ChooseIconViewModel()
    @Binding var filterModel: Filter
    
    @State private var isIconChoosed = false
    @State var getSelectedImageUrl:String = ""
    @State var getSelectedImageId:String = ""
    @Environment(\.horizontalSizeClass) var horizontalSizeClass
    
    let rows = [
        GridItem(.fixed(50)),
        GridItem(.fixed(230)),
    ]
    
    let iPadRows = [
        GridItem(.fixed(100)),
        GridItem(.fixed(230)),
    ]
    
    var selectedUrl:String = ""
    
    @ViewBuilder
    func placeholderImage() -> some View {
        Image(systemName: "photo")
            .renderingMode(.original)
            .resizable()
            .padding()
            .aspectRatio(contentMode: .fit)
            .frame(width: Constants.kWidth * 0.30,height: Constants.kHeight * 0.15)
            .foregroundColor(.gray)
    }
    
    var body: some View {
        if UIDevice.current.userInterfaceIdiom == .pad {
            GeometryReader { geometry in
        ZStack(alignment: .top) {
            Color.black
                .ignoresSafeArea()
            VStack() {
                ScrollView{
                    LazyHGrid(rows: iPadRows,spacing: 50) {
                        ForEach(chooseIconViewModel.getChooseProfileIconslist().indices, id: \.self) { indexUrl in
                            Button(action: {
                                getSelectedImageUrl = chooseIconViewModel.getChooseProfileIconsIcon(index: indexUrl)
                                getSelectedImageId = chooseIconViewModel.getChooseProfileIconsId(index: indexUrl)
                                filterModel = Filter(getSelectedImageUrl: getSelectedImageUrl,getSelectedImageId: getSelectedImageId)
                                onDismiss?(filterModel)
                                presentationMode.wrappedValue.dismiss()
                            }){
                                AsyncImage(url: URL(string: chooseIconViewModel.getChooseProfileIconsIcon(index: indexUrl))){phase in
                                    switch phase {
                                    case .empty:
                                        CardShimmerChooseIconForiPad()
                                            .clipShape(RoundedRectangle(cornerRadius: 6))
                                            .frame(width: 150,height: 150)
                                            .padding(.leading,10)
                                        
                                    case .success(let image):
                                        image
                                            .resizable()
                                            .aspectRatio(contentMode: .fit)
                                            .frame(width: 150,height: 150)
                                            .foregroundColor(.white)
                                            .padding(.all,2)
                                            .background(Color(ColorPalette.ott_palette_grey_600))
                                            .clipShape(RoundedRectangle(cornerRadius: 6))
                                            
                                    case .failure:
                                        CardShimmerChooseIconForiPad()
                                            .clipShape(RoundedRectangle(cornerRadius: 6))
                                            .frame(width: 150,height: 150)
                                            .padding(.leading,10)
                                            .padding(.bottom,10)
                                    @unknown default:
                                        EmptyView()
                                    }
                                }
                                
                            }
                            .padding(.top,Constants.kHeight * 0.05)
                            
                        }
                        
                    }
                }
            }
        }
        .navigationTitle("Choose Icon")
        .navigationBarBackButtonHidden(false)
        .onAppear(){
            print("API Call for ChooseIconView --> ")
            chooseIconViewModel.callChooseProfileIcon(viewCallBack: {},viewErrorCallBack:{
                errorResponse in
            })
            
            
        }
    }
    
        }else if horizontalSizeClass == .compact{
            GeometryReader { geometry in
        ZStack(alignment: .top) {
            Color.black
                .ignoresSafeArea()
            VStack() {
                ScrollView{
                    LazyHGrid(rows: rows,spacing: 10) {
                        ForEach(chooseIconViewModel.getChooseProfileIconslist().indices, id: \.self) { indexUrl in
                            Button(action: {
                                getSelectedImageUrl = chooseIconViewModel.getChooseProfileIconsIcon(index: indexUrl)
                                getSelectedImageId = chooseIconViewModel.getChooseProfileIconsId(index: indexUrl)
                                filterModel = Filter(getSelectedImageUrl: getSelectedImageUrl,getSelectedImageId: getSelectedImageId)
                                onDismiss?(filterModel)
                                presentationMode.wrappedValue.dismiss()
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
                                
                            }
                            .padding(.top,Constants.kHeight * 0.10)
                            
                        }
                        
                    }
                }
            }
        }
        .navigationTitle("Choose Icon")
        .navigationBarBackButtonHidden(false)
        .onAppear(){
            print("API Call for ChooseIconView --> ")
            chooseIconViewModel.callChooseProfileIcon(viewCallBack: {},viewErrorCallBack:{
                errorResponse in
            })
            
            
        }
    }
        }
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


struct CardShimmerChooseIconForiPad : View {
    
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
                .frame(width: 150,height: 150)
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
