//
//  MovieInfoTvView.swift
//  FridaayTv
//
//  Created by Inovatrik on 01/11/23.
//

import SwiftUI
import FridaayOttCore

struct MovieInfoTvView: View {
    @State var isNavigateToMoreLikeThis = false
    @State var video_id:String = ""
    @State var sub_video_id:String = ""
    @StateObject var movieInfoViewModel: MovieInfoViewModel = MovieInfoViewModel()
    // Environment variable to dismiss the view (back navigation)
    @Environment(\.dismiss) private var dismiss
    @State var isNavigateToHome = false
    @State public var getImageUrl:String = ""
    @State public var getProfileName:String = ""
    @FocusState var isButtonFocused: Bool
    @State var isNavigateToVideoPlayer: Bool = false
    @State private var videoURL: URL? = nil
    
    
    var body: some View {
        NavigationStack{
            ZStack(alignment: .leading){
                Color.black
                    .ignoresSafeArea()
                //            AsyncImage(url: URL(string: "movieInfoViewModel.getMainMovieThumbnailImage()"))
                AsyncImage(url: URL(string: movieInfoViewModel.getTrailerThumbnailImage())){ phase in
                    switch phase {
                    case .empty:
                        CardShimmerChooseIcon()
                            .clipShape(RoundedRectangle(cornerRadius: 6))
                            .frame(width: UIScreen.main.bounds.height,height: UIScreen.main.bounds.height)
                            .padding(.leading,10)
                        
                    case .success(let image):
                        image
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: UIScreen.main.bounds.width,height: UIScreen.main.bounds.height)
                            .foregroundColor(.white)
                        //                        .clipShape(RoundedRectangle(cornerRadius: 6))
                        
                    case .failure:
                        CardShimmerChooseIcon()
                            .clipShape(RoundedRectangle(cornerRadius: 6))
                            .frame(width: UIScreen.main.bounds.height,height: UIScreen.main.bounds.height)
                            .padding(.leading,10)
                    @unknown default:
                        EmptyView()
                    }
                }
                .overlay(
                    //                LinearGradient(gradient: Gradient(colors: [.black, .clear]),
                    //                               startPoint: .topLeading,
                    //                               endPoint: .bottomTrailing)
                    
                    LinearGradient(gradient: Gradient(colors: [.black, .black, .clear]), startPoint: .bottomLeading, endPoint: .top)
                )
                
                VStack(alignment: .leading) {
                    Text(movieInfoViewModel.getMainMovieTitle())
                        .foregroundColor(.white)
                        .font(.system(size: 40,weight: .bold))
                        .padding(.bottom,50)
                    Text(movieInfoViewModel.getMainMovieDescription())
                        .foregroundColor(.white)
                        .font(.system(size: 30,weight: .semibold))
                        .frame(width: UIScreen.main.bounds.width * 0.44,alignment: .leading)
                        .lineLimit(3)
                        .padding(.bottom,30)
                        .multilineTextAlignment(.leading)
                    HStack(spacing: 0){
                        Text("Cast:")
                            .foregroundColor(.white)
                            .font(.system(size: 30))
                            .padding(.trailing,63)
                        Text(movieInfoViewModel.getMainMovieCast())
                            .foregroundColor(.white)
                            .font(.system(size: 30))
                    }
                    .padding(.bottom,10)
                    HStack(spacing: 0){
                        Text("Director:")
                            .foregroundColor(.white)
                            .font(.system(size: 30))
                            .padding(.trailing,20)
                        Text(movieInfoViewModel.getMainMovieDirector())
                            .foregroundColor(.white)
                            .font(.system(size: 30))
                    }
                    .padding(.bottom,10)
                    Text(movieInfoViewModel.getMainMovieAudioLanguage())
                        .foregroundColor(.white)
                        .font(.system(size: 30))
                        .padding(.bottom,60)
                    HStack{
                        Button(action:{
                            movieInfoViewModel.action_type = "unlike"
                            if(movieInfoViewModel.getMainMovieUnLiked() == false){
                                movieInfoViewModel.callLikeUnlikeLove(viewCallBack: {
                                    movieInfoViewModel.callMovieInfoGetVideoById(video_id: video_id, sub_video_id: sub_video_id, viewCallBack: {}, viewErrorCallBack: {
                                        errorResponse in
                                    })
                                }, viewErrorCallBack: {errorResponse in})
                            }
                            printLog("UnLike icon tapped")
                        }){
                            Image(systemName: movieInfoViewModel.getMainMovieUnLiked() == true ? "hand.thumbsdown.fill": "hand.thumbsdown")
                                .resizable()
                                .foregroundColor(movieInfoViewModel.getMainMovieUnLiked() == true ?.blue
                                                 :.white)
                                .frame(width: 40,height: 40)
                        }
                        Button(action: {
                            movieInfoViewModel.action_type = "like"
                            if(movieInfoViewModel.getMainMovieLiked() == false){
                                movieInfoViewModel.callLikeUnlikeLove(viewCallBack: {
                                    movieInfoViewModel.callMovieInfoGetVideoById(video_id: video_id, sub_video_id: sub_video_id, viewCallBack: {}, viewErrorCallBack: {
                                        errorResponse in
                                    })
                                }, viewErrorCallBack: {errorResponse in})
                            }
                            printLog("Like icon tapped")
                            
                        }){
                            Image(systemName: movieInfoViewModel.getMainMovieLiked() == true ? "hand.thumbsup.fill": "hand.thumbsup")
                                .resizable()
                                .foregroundColor(movieInfoViewModel.getMainMovieLiked() == true ?.blue
                                                 :.white)
                                .frame(width: 40,height: 40)
                        }
                        Button(action: {
                            movieInfoViewModel.action_type = "love"
                            if(movieInfoViewModel.getMainMovieWishLove() == false){
                                movieInfoViewModel.callLikeUnlikeLove(viewCallBack: {
                                    movieInfoViewModel.callMovieInfoGetVideoById(video_id: video_id, sub_video_id: sub_video_id, viewCallBack: {}, viewErrorCallBack: {
                                        errorResponse in
                                    })
                                }, viewErrorCallBack: {errorResponse in})
                            }
                            printLog("Heart icon tapped")
                            
                        }){
                            Image(systemName: movieInfoViewModel.getMainMovieWishLove() == true ?"suit.heart.fill" : "suit.heart")
                                .resizable()
                                .foregroundColor(movieInfoViewModel.getMainMovieWishLove() == true ?.blue
                                                 :.white)
                                .frame(width: 40,height: 40)
                        }
                    }
                    .padding(.bottom,60)
                    //                .padding(.leading,50)
                    Button(action: {
                        videoURL = URL(string: "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4")
                        isNavigateToVideoPlayer = true
                    }){
                        HStack{
                            Image(systemName: "play.fill")
                                .resizable()
                                .foregroundColor(.white)
                                .frame(width: 30,height: 30)
                            Text("Play")
                                .foregroundColor(.white)
                                .font(.system(size: 30))
                        }
                        .padding(.trailing,Constants.kWidth * 0.07)
                    }
                    .buttonStyle(PlainButtonStyle())
                    .padding(.bottom,20)
                    .focused($isButtonFocused)
                    .navigationDestination(isPresented: $isNavigateToVideoPlayer) {
                        if let videoURL = videoURL {
                            VideoPlayerTvView(videoURL: videoURL)
                        } else {
                            Text("Invalid URL")
                                .foregroundColor(.white)
                        }
                    }
                    Button(action: {
                        isNavigateToMoreLikeThis = true
                        printLog("Video ID -> \(movieInfoViewModel.getVideoByIndexId(index: 0)) >>> Sub Video ID -> \(movieInfoViewModel.getSubVideoByIndexId(index: 0))")
                    }){
                        HStack{
                            Image(systemName: "rectangle.3.offgrid.fill")
                                .resizable()
                                .foregroundColor(.white)
                                .frame(width: 30,height: 30)
                            Text("More Like This")
                                .foregroundColor(.white)
                                .font(.system(size: 30))
                        }
                    }
                    .buttonStyle(PlainButtonStyle())
                    .padding(.bottom,20)
                    .navigationDestination(isPresented: $isNavigateToMoreLikeThis, destination: {
                        MoreLikeThisTvView(video_id: movieInfoViewModel.getVideoByIndexId(index: 0),sub_video_id: movieInfoViewModel.getSubVideoByIndexId(index: 0),getImageUrl: getImageUrl, getProfileName: getProfileName)
                    })
                    .navigationDestination(isPresented: $isNavigateToHome, destination: {
                        HomeTvView(getImageUrl: getImageUrl, getProfileName: getProfileName)
                    })
                    Button(action: {
                        callAddRemoveWishListFromMovieInfo()
                        printLog("Add wishlist icon tapped")
                    }){
                        HStack{
                            Image(systemName: movieInfoViewModel.isAddRemoveWishFromMovieInfo == false ? "plus" : "minus.circle")
                                .resizable()
                                .foregroundColor(.white)
                                .frame(width: 30,height: 30)
                            Text(movieInfoViewModel.isAddRemoveWishFromMovieInfo == false ? "Add to My List" : "Remove from My List")
                                .foregroundColor(.white)
                                .font(.system(size: 30))
                        }
                    }
                    .buttonStyle(PlainButtonStyle())
                    .padding(.bottom,20)
                }
                .padding(.leading, Constants.kWidth * 0.05)
                //                .padding(.leading,UIScreen.main.bounds.height * 0.15)
                //                Spacer()
                
            }
            .onAppear(){
                isButtonFocused = true // Set initial focus
                DispatchQueue
                    .main
                    .asyncAfter(deadline:
                            .now() + 1) {
                                //                            testVideo = true
                                //                                                        testSeasonCount = true
                                printLog("Trailer url >>> \(movieInfoViewModel.getMainMovieTitle()) -> \(isButtonFocused)")
                            }
                movieInfoViewModel.sub_video_id = sub_video_id
                movieInfoViewModel.callMovieInfoGetVideoById(video_id:video_id,sub_video_id: sub_video_id,viewCallBack: {
                    movieInfoViewModel.callGetSimiliar(viewCallBack: {}, viewErrorCallBack: {
                        errorResponse in
                        printLog("Get Similar video \(errorResponse)")
                    })
                }, viewErrorCallBack: {
                    errorResponse in
                    printLog("Get Video by id \(errorResponse)")
                })
                printLog("Image Url -> \(getImageUrl) >>> Name -> \(getProfileName)>>>Focused -> \(isButtonFocused)")
            }
            .onExitCommand {
                
                    printLog("Movie Info Tv View on Exit Command called >>>>")
                    
                handleMenuButtonAction() // Custom back navigation logic
            }
        }
    }
    
    /// Handles the "menu" button press for back navigation
    private func handleMenuButtonAction() {
        if isNavigateToMoreLikeThis {
            // If navigating to the "More Like This" view, reset the flag to go back
            isNavigateToMoreLikeThis = false
            printLog("handleMenuButtonAction isNavigateToMoreLikeThis called >>>>")
        } else {
            // Otherwise, dismiss the current view to navigate back
            isNavigateToHome = true
            printLog("handleMenuButtonAction dismiss called >>>> \(getImageUrl)")
        }
    }
    
    func callAddRemoveWishListFromMovieInfo(){
        if(movieInfoViewModel.isAddRemoveWishFromMovieInfo == false){
            movieInfoViewModel.callAddWishList(viewCallBack: {
                movieInfoViewModel.callMovieInfoGetVideoById(video_id: video_id, sub_video_id: sub_video_id, viewCallBack: {}, viewErrorCallBack: {errorResponse in})
            }, viewErrorCallBack: {
                errorResponse in
                print("ErrorResponse \(errorResponse)")
            })
        }else{
            movieInfoViewModel.callRemoveWishList(viewCallBack: {
                movieInfoViewModel.callMovieInfoGetVideoById(video_id: video_id, sub_video_id: sub_video_id, viewCallBack: {}, viewErrorCallBack: {errorResponse in})
            }, viewErrorCallBack: {
                errorResponse in
                print("ErrorResponse \(errorResponse)")
            })
        }
        movieInfoViewModel.isAddRemoveWishFromMovieInfo = !movieInfoViewModel.isAddRemoveWishFromMovieInfo
    }
}

#Preview {
    MovieInfoTvView()
}
