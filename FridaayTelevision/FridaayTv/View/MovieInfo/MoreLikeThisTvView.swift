//
//  MoreLikeThisTvView.swift
//  FridaayTv
//
//  Created by Inovatrik on 01/11/23.
//

import SwiftUI
import FridaayOttCore


struct MoreLikeThisTvView: View {
    
    @StateObject var movieInfoViewModel: MovieInfoViewModel = MovieInfoViewModel()
    @StateObject var homeViewModel: HomeViewModel = HomeViewModel()
    
    @State var video_id:String = ""
    @State var sub_video_id:String = ""
    @State public var isNavigateToInfo : Bool = false
    @State public var currentIndex: Int?
    @FocusState var isFocusInfoScreen: Bool
    @State  var getImageUrl:String = ""
    @State  var getProfileName:String = ""
    
    var body: some View {
        NavigationStack{
            ZStack{
                Color.black
                    .ignoresSafeArea()
                HStack(alignment: .top){
                    VStack(alignment: .leading) {
                        Text(movieInfoViewModel.getMainMovieTitle())
                            .foregroundColor(.white)
                            .font(.system(size: 80,weight: .heavy))
                        HStack {
                            Text("73 % match")
                                .font(.system(size: 30,weight: .bold))
                                .foregroundColor(.green)
                            Text("2022")
                                .foregroundColor(.white)
                                .font(.system(size: 30,weight: .bold))
                            Text("11m 16s")
                                .foregroundColor(.white)
                                .font(.system(size: 30,weight: .bold))
                            Text("13+")
                                .foregroundColor(.white)
                                .font(.system(size: 30,weight: .bold))
                                .padding(.horizontal,10)
                                .padding(.vertical,5)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 10)
                                        .stroke(Color.white, lineWidth: 3)
                                )
                        }
                        .padding(.bottom,UIScreen.main.bounds.height * 0.20)
                        Button(action: {}){
                            HStack{
                                Text("More Like This")
                                    .font(.system(size: 30,weight: .bold))
                                    .foregroundColor(.white)
                                    .padding(.trailing,UIScreen.main.bounds.width * 0.08)
                                //                            Spacer().frame(width: UIScreen.main.bounds.width * 0.07)
                                Text("\(movieInfoViewModel.getMovieInfoList().count)  videos")
                                    .foregroundColor(.white)
                                    .font(.system(size: 30,weight: .bold))
                            }
                        }
                    }
                    .focusSection()
                    .padding(.top,UIScreen.main.bounds.height * 0.05)
                    ScrollView(showsIndicators: false){
                        ForEach(movieInfoViewModel.getMovieInfoList().indices,id: \.self) { item in
                            Button(action: {
                                currentIndex = item
                                isNavigateToInfo = true
                                printLog("Video_ID -> \(movieInfoViewModel.getVideoByIndexId(index: item)) >>> Sub_video_ID -> \(movieInfoViewModel.getSubVideoByIndexId(index: item))")
                            }) {
                                HStack{
                                    AsyncImage(url: URL(string: movieInfoViewModel.getMovieInfoThumbnailImage(index: item))){ phase in
                                        switch phase {
                                        case .empty:
                                            CardShimmerChooseIcon()
                                                .clipShape(RoundedRectangle(cornerRadius: 6))
                                                .frame(width: UIScreen.main.bounds.width * 0.3,height: UIScreen.main.bounds.height*0.4)
                                                .padding(.leading,10)
                                            
                                        case .success(let image):
                                            image
                                                .resizable()
                                            //                                .aspectRatio(contentMode: .fill)
                                                .frame(width: UIScreen.main.bounds.width * 0.3,height: UIScreen.main.bounds.height*0.4)
                                                .foregroundColor(.white)
                                                .clipShape(RoundedRectangle(cornerRadius: 6))
                                            
                                        case .failure:
                                            CardShimmerChooseIcon()
                                                .clipShape(RoundedRectangle(cornerRadius: 6))
                                                .frame(width: UIScreen.main.bounds.width * 0.3,height: UIScreen.main.bounds.height*0.4)
                                                .padding(.leading,10)
                                                .padding(.bottom,10)
                                        @unknown default:
                                            EmptyView()
                                        }
                                    }
                                    VStack(alignment: .leading){
                                        Text(movieInfoViewModel.getMovieInfoTitle(index: item))
                                            .foregroundColor(.white)
                                            .font(.system(size: 40,weight: .bold))
                                            .lineLimit(1)
                                            .padding(.bottom,30)
                                        
                                        Text(movieInfoViewModel.getMovieInfoDescription(index: item))
                                            .foregroundColor(.white)
                                            .multilineTextAlignment(.leading)
                                            .font(.system(size: 30,weight: .semibold))
                                            .lineLimit(3)
                                            .padding(.bottom,30)
                                    }
                                }
                                .navigationDestination(isPresented: $isNavigateToInfo, destination: {
                                    MovieInfoTvView(video_id: movieInfoViewModel.getVideoByIndexId(index: currentIndex ?? 0), sub_video_id: movieInfoViewModel.getSubVideoByIndexId(index: currentIndex ?? 0),getImageUrl: getImageUrl, getProfileName: getProfileName, isButtonFocused: _isFocusInfoScreen)
                                })
                            }
                            .padding(.bottom,20)
                            .focused($isFocusInfoScreen)
                        }
                    }
                    .focusSection()
                }
            }
            .onAppear(){
                movieInfoViewModel.sub_video_id = sub_video_id
                print("Entered More like this view >>>>")
                movieInfoViewModel.callMovieInfoGetVideoById(video_id: video_id, sub_video_id: sub_video_id, viewCallBack: {
                    movieInfoViewModel.callGetSimiliar(viewCallBack: {}, viewErrorCallBack: {
                        errorResponse in
                        printLog("Get Similar video \(errorResponse)")
                    })
                }, viewErrorCallBack: {
                    errorResponse in
                })
            }
            .onExitCommand {
                isNavigateToInfo = true // Custom back navigation logic
            }
        }
    }
}

#Preview {
    MoreLikeThisTvView()
}
