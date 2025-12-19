//
//  CategoriesTvView.swift
//  FridaayTv
//
//  Created by Inovatrik on 09/11/23.
//

import SwiftUI
import FridaayOttCore

struct CategoriesTvView: View {
    @StateObject var homeViewModel: HomeViewModel = HomeViewModel()
    
    @FocusState private var isCategoryFocused:Int?
    @State public var currentCategoryIndex:Int = 0
    @State public var isNavigateToHomeScreenFromCategories:Bool = false
    
    
    
    var body: some View {
        NavigationStack{
        ZStack(alignment: .leading){
            Color.black
                .ignoresSafeArea()
            ScrollView(showsIndicators: false){
                VStack{
                    ForEach(homeViewModel.getAllVideoGenresResponse().indices, id: \.self) { index in
                        Button(action: {
                            currentCategoryIndex = index
                            isNavigateToHomeScreenFromCategories = true
                            printLog("Current Category Index -> \(currentCategoryIndex)")
                            //                            homeViewModel.updateSelectedCategoryType(index: index)
                        }){
                            HStack(spacing: 0){
                                if(isCategoryFocused == index){
                                    Rectangle()
                                        .fill(.blue)
                                        .frame(width: 10, height: 60)
                                        .padding(.trailing,20)
                                }
                                
                                Text(homeViewModel.getAllVideoGenresTitleList(index: index))
                                    .font(.system(size: 28,weight: .bold))
                                    .foregroundColor(.white)
//                                    .font(.system(size: 20,weight: .medium))
                                    .padding()
                                    .padding(.leading,10)
                            }
                        }
                        .focused($isCategoryFocused, equals: index)
                        .onChange(of: isCategoryFocused){newCategoryValue in
                            if(newCategoryValue == index){
                                currentCategoryIndex = newCategoryValue ?? 0
                                printLog("New Category Value -> \(currentCategoryIndex)")
                            }
                        }
                        .navigationDestination(isPresented: $isNavigateToHomeScreenFromCategories, destination: {
                            HomeTvView()
                        })
                    }
                    .padding(.all,10)
                }
            }
        }
    }
        .overlay(alignment: .bottomTrailing){
            HStack(spacing: 0){
                Rectangle()
                    .fill(.blue)
                    .frame(width: 10, height: 60)
                    .padding(.trailing,20)
                Text("All Categories")
                    .font(.system(size: 28,weight: .bold))
            }
            .padding(.trailing,Constants.kWidth * 0.03)
            .padding(.bottom,Constants.kWidth * 0.04)
        }
        .focusable()
        .onAppear(){
            if homeViewModel.getAllVideoGenresResponse().indices.first != nil {
                isCategoryFocused = 0 // Set initial focus
            }
            self.homeViewModel.callAllVideoGenres(viewCallBack: {}, viewErrorCallBack: {
                errorResponse in
            })
            print("Count >>> \(homeViewModel.getAllVideoGenresResponse().indices)")
        }
        .onExitCommand {
            printLog("Categories Tv View on Exit Command called >>>>")
            isNavigateToHomeScreenFromCategories = true
        }
    }
}

#Preview {
    CategoriesTvView(homeViewModel: HomeViewModel())
}
