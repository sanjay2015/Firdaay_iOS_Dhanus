//
//  MyWishListView.swift
//  FridaayMobile
//
//  Created by Uthiramoorthy Manickam on 29/09/23.
//

import SwiftUI
import FridaayOttCore
import AVKit

struct MyWishListView: View {
    @StateObject var myWishListViewModel: MyWishListViewModel = MyWishListViewModel()
    @State private var isNavigateToInfoView = false
    @State  var currentSearchIndex: Int?
    @State  var imageToHome = ""
    @State  var nameToHome = ""
    @State public var isGoToHome: Bool = false
    
    @Environment(\.horizontalSizeClass) var horizontalSizeClass
    
    var body: some View {
        if UIDevice.current.userInterfaceIdiom == .pad {
            ZStack(alignment: .leading){
                Color.black
                    .ignoresSafeArea()
                VStack{
                    if(myWishListViewModel.getMyWishListCount().isEmpty){
                        HStack{
                            Spacer()
                            VStack{
                                
                                Text(LocalizedStringKey("action_empty_wishlist"))
                                    .foregroundColor(.white)
                                    .font(.system(size: 32,weight: .bold))
                                    .padding(.leading,5)
                                    .padding(.bottom,20)
                                
                                Text(LocalizedStringKey("action_see_something_text"))
                                    .foregroundColor(.white.opacity(0.6))
                                    .font(.system(size: 18,weight: .semibold))
                                    .padding(.leading,5)
                                    .lineLimit(2)
                                    .multilineTextAlignment(.center)
                                    .padding(.bottom,20)
                                
                                OttButtonView(
                                    buttonText: LocalizedStringKey("action_find_something_button_text"),
                                    buttonColor: .white,
                                    buttonBorderColor: .white,
                                    buttonTextColor: .black,
                                    width: Constants.kWidth * 0.3,
                                    height: Constants.kHeight * 0.04,
                                    buttonCornerRadius: 2,
                                    onTapAction: {
                                        isGoToHome = true
                                    }
                                )
                                NavigationLink("", destination: LandingUIView(imageToHome,nameToHome), isActive: $isGoToHome)
                            }
                            
                            Spacer()
                        }
                        .background(.black)
                        .ignoresSafeArea()
                    }else{
                        ScrollView() {
                            VStack(alignment: .leading) {
                                
                                ForEach(myWishListViewModel.getMyWishListCount().indices, id: \.self) { index in
                                    Button(action: {
                                        currentSearchIndex = index
                                        isNavigateToInfoView = true
                                    }){
                                        HStack() {
                                            AsyncImage(url: URL(string: myWishListViewModel.getMyWishListMovieImage(index: index))){phase in
                                                switch phase {
                                                case .empty:
                                                    CardShimmer()
                                                        .frame(width: Constants.kWidth * 0.27 ,height: Constants.kHeight * 0.28,alignment: .leading)
                                                        .padding(.leading,10)
                                                    
                                                case .success(let image):
                                                    image
                                                        .resizable()
                                                        .aspectRatio(contentMode: .fit)
                                                        .frame(width: Constants.kWidth * 0.27 ,height: Constants.kHeight * 0.28,alignment: .leading)
                                                        .padding(.leading,10)
                                                    
                                                case .failure:
                                                    CardShimmer(index: index)
                                                        .frame(width: Constants.kWidth * 0.27 ,height: Constants.kHeight * 0.28,alignment: .leading)
                                                        .padding(.leading,10)
                                                @unknown default:
                                                    EmptyView()
                                                }
                                            }
                                            
                                            VStack(alignment: .leading){
                                                
                                                Text("\(myWishListViewModel.getMyWishListMovieName(index: index))")
                                                    .foregroundColor(.white)
                                                    .font(.system(size: 24,weight: .bold))
                                                //                                                .padding(.leading,5)
                                                    .padding(.bottom,3)
                                                
                                                Text("\(myWishListViewModel.getMyWishListMovieDescription(index: index))")
                                                    .foregroundColor(.white)
                                                    .font(.system(size: 20,weight: .semibold))
                                                //                                                .padding(.leading,5)
                                                    .lineLimit(3)
                                                    .multilineTextAlignment(.leading)
                                                
                                            }
                                            //                                        Spacer()
                                            //                                        Image(systemName: "play.circle")
                                            //                                            .resizable()
                                            //                                            .foregroundColor(.white)
                                            //                                            .frame(width: 30,height: 30)
                                        }
                                        .padding(.trailing,20)
                                        //                            .padding(.leading,20)
                                    }
                                }
                            }
                            .padding(.top,Constants.kHeight * 0.05)
                            NavigationLink("", destination: MovieDetailUIView(video_id:myWishListViewModel.getVideoByIndexId(index: currentSearchIndex ?? 0),sub_video_id: myWishListViewModel.getSubVideoByIndexId(index: currentSearchIndex ?? 0),profileImage: imageToHome,  selectedEpisodeIndex: 0),isActive: $isNavigateToInfoView)
                        }
                        
                    }
                }
            }
            .tabItem {
                Image(systemName: "plus")
                Text("My List")
            }
            .onAppear(){
                print("Entered My list View ...!")
                self.myWishListViewModel.callMyWishList(viewCallBack: {
                    
                    printLog("success response call back")
                }, viewErrorCallBack: {errorResponse in
                    
                    printLog("error response call back \(errorResponse.apiErrorMessage) \(errorResponse.apiErrorMessage)")
                    
                    
                })
            }
        }else if horizontalSizeClass == .compact{
                ZStack(alignment: .leading){
                    Color.black
                        .ignoresSafeArea()
                    VStack{
                        if(myWishListViewModel.getMyWishListCount().isEmpty){
                            HStack{
                                Spacer()
                                VStack{
                                    
                                    Text(LocalizedStringKey("action_empty_wishlist"))
                                        .foregroundColor(.white)
                                        .font(.system(size: 30,weight: .bold))
                                        .padding(.leading,5)
                                        .padding(.bottom,20)
                                    
                                    Text(LocalizedStringKey("action_see_something_text"))
                                        .foregroundColor(.white.opacity(0.6))
                                        .font(.system(size: 14))
                                        .padding(.leading,5)
                                        .lineLimit(2)
                                        .multilineTextAlignment(.center)
                                        .padding(.bottom,20)
                                    
                                    OttButtonView(
                                        buttonText: LocalizedStringKey("action_find_something_button_text"),
                                        buttonColor: .white,
                                        buttonBorderColor: .white,
                                        buttonTextColor: .black,
                                        width: Constants.kWidth * 0.7,
                                        height: Constants.kHeight * 0.04,
                                        textSize: 14,
                                        buttonCornerRadius: 2,
                                        onTapAction: {
                                            isGoToHome = true
                                        }
                                    )
                                    NavigationLink("", destination: LandingUIView(imageToHome,nameToHome), isActive: $isGoToHome)
                                }
                                
                                Spacer()
                            }
                            .background(.black)
                            .ignoresSafeArea()
                        }else{
                            ScrollView() {
                                VStack(alignment: .leading) {
                                    
                                    ForEach(myWishListViewModel.getMyWishListCount().indices, id: \.self) { index in
                                        Button(action: {
                                            currentSearchIndex = index
                                            isNavigateToInfoView = true
                                        }){
                                            HStack {
                                                AsyncImage(url: URL(string: myWishListViewModel.getMyWishListMovieImage(index: index))){phase in
                                                    switch phase {
                                                    case .empty:
                                                        CardShimmer()
                                                            .frame(width: Constants.kWidth * 0.31 ,height: Constants.kHeight * 0.25)
                                                            .padding(.leading,10)
                                                        
                                                    case .success(let image):
                                                        image
                                                            .resizable()
                                                            .aspectRatio(contentMode: .fit)
                                                            .frame(width: Constants.kWidth * 0.31 ,height: Constants.kHeight * 0.25)
                                                            .padding(.leading,10)
                                                        
                                                    case .failure:
                                                        CardShimmer(index: index)
                                                            .frame(width: Constants.kWidth * 0.31 ,height: Constants.kHeight * 0.25)
                                                            .padding(.leading,10)
                                                    @unknown default:
                                                        EmptyView()
                                                    }
                                                }
                                                
                                                VStack(alignment: .leading){
                                                    
                                                    Text("\(myWishListViewModel.getMyWishListMovieName(index: index))")
                                                        .foregroundColor(.white)
                                                        .font(.system(size: 24,weight: .bold))
                                                        .padding(.leading,5)
                                                        .padding(.bottom,3)
                                                    
                                                    Text("\(myWishListViewModel.getMyWishListMovieDescription(index: index))")
                                                        .foregroundColor(.white)
                                                        .font(.system(size: 14,weight: .semibold))
                                                        .padding(.leading,5)
                                                        .lineLimit(3)
                                                        .multilineTextAlignment(.leading)
                                                    
                                                }
                                                //                                        Spacer()
                                                //                                        Image(systemName: "play.circle")
                                                //                                            .resizable()
                                                //                                            .foregroundColor(.white)
                                                //                                            .frame(width: 30,height: 30)
                                            }
                                            .padding(.trailing,20)
                                            //                            .padding(.leading,20)
                                        }
                                    }
                                }
                                .padding(.top,40)
                                NavigationLink("", destination: MovieDetailUIView(video_id:myWishListViewModel.getVideoByIndexId(index: currentSearchIndex ?? 0),sub_video_id: myWishListViewModel.getSubVideoByIndexId(index: currentSearchIndex ?? 0),profileImage: imageToHome,  selectedEpisodeIndex: 0),isActive: $isNavigateToInfoView)
                            }
                            
                        }
                    }
                }
                .tabItem {
                    Image(systemName: "plus")
                    Text("My List")
                }
                .onAppear(){
                    print("Entered My list View ...!")
                    self.myWishListViewModel.callMyWishList(viewCallBack: {
                        
                        printLog("success response call back")
                    }, viewErrorCallBack: {errorResponse in
                        
                        printLog("error response call back \(errorResponse.apiErrorMessage) \(errorResponse.apiErrorMessage)")
                        
                        
                    })
                }
        }
    }
}


struct MyWishListView_Previews: PreviewProvider {
    static var previews: some View {
        MyWishListView()
    }
}
