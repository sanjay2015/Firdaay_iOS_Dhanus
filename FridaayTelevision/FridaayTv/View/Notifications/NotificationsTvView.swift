//
//  NotificationsTvView.swift
//  FridaayTv
//
//  Created by Inovatrik on 09/11/23.
//

import SwiftUI
import FridaayOttCore

struct NotificationsTvView: View {
    @StateObject var notificationsListViewModel: NotificationsViewModel = NotificationsViewModel()
    
    
    @FocusState private var isFocusedNotifications:Int?
    @State  var currentNotificationsIndex: Int = 0
    @State public var getCurrentNotificationImage:String = ""
    @State public var getCurrentNotificationVideoId:String = ""
    @State public var getCurrentNotificationSubVideoId:String = ""
    @State public var isNavigateToInfoFromNotifications:Bool = false
    
    var body: some View {
        NavigationStack{
        ZStack(alignment: .leading){
            Color.black
                .ignoresSafeArea()
            AsyncImage(url: URL(string: getCurrentNotificationImage)){ phase in
                switch phase {
                case .empty:
                    CardShimmerChooseIcon()
                        .clipShape(RoundedRectangle(cornerRadius: 6))
                        .frame(width: UIScreen.main.bounds.width,height: UIScreen.main.bounds.height)
                        .padding(.leading,10)
                    
                case .success(let image):
                    image
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(width: UIScreen.main.bounds.width,height: UIScreen.main.bounds.height)
                        .foregroundColor(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 6))
                    
                case .failure:
                    CardShimmerChooseIcon()
                        .clipShape(RoundedRectangle(cornerRadius: 6))
                        .frame(width: UIScreen.main.bounds.width,height: UIScreen.main.bounds.height)
                        .padding(.leading,10)
                        .padding(.bottom,10)
                @unknown default:
                    EmptyView()
                }
            }.overlay(
                //                 LinearGradient(gradient: Gradient(colors: [.black, .clear]),
                //                               startPoint: .topLeading,
                //                               endPoint: .bottomTrailing)
                LinearGradient(gradient: Gradient(colors: [.clear, .black]), startPoint: .top, endPoint: .bottom)
            )
            VStack{
                ScrollView(showsIndicators: false){
                    
                    ForEach(0..<notificationsListViewModel.getNotificationsListCount().count,id: \.self) { item in
                        Button(action: {
                            currentNotificationsIndex = item
                            isNavigateToInfoFromNotifications = true
                            printLog("Current Notifications Index -> \(currentNotificationsIndex)")
                        }) {
                            HStack{
                                AsyncImage(url: URL(string: "\(notificationsListViewModel.getNotificationBannerImage(index: item))")){ phase in
                                    switch phase {
                                    case .empty:
                                        CardShimmerChooseIcon()
                                            .clipShape(RoundedRectangle(cornerRadius: 6))
                                            .frame(width: UIScreen.main.bounds.width * 0.3,height: UIScreen.main.bounds.height*0.4)
                                            .padding(.leading,10)
                                        
                                    case .success(let image):
                                        image
                                            .resizable()
                                            .aspectRatio(contentMode: .fit)
                                            .frame(width: UIScreen.main.bounds.width * 0.33,height: UIScreen.main.bounds.height*0.4)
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
                                    Text("\(notificationsListViewModel.getNotificationMovieTitle(index: item))")
                                        .foregroundColor(.white)
                                        .font(.system(size: 40,weight: .bold))
                                        .padding(.bottom,30)
                                    Text("\(notificationsListViewModel.getNotificationMovieDescription(index: item))")
                                        .foregroundColor(.white)
                                        .multilineTextAlignment(.leading)
                                        .font(.system(size: 30,weight: .semibold))
                                        .lineLimit(3)
                                        .padding(.bottom,30)
                                }
                            }
                        }
                        .focused($isFocusedNotifications, equals: item)
                        .onChange(of: isFocusedNotifications){ newNotifications in
                            if(newNotifications == item){
                                currentNotificationsIndex = newNotifications ?? 0
                                getCurrentNotificationImage = notificationsListViewModel.getNotificationBannerImage(index: currentNotificationsIndex)
                                getCurrentNotificationVideoId = notificationsListViewModel.getVideoIdFromNotifications(index: currentNotificationsIndex)
                                getCurrentNotificationSubVideoId = notificationsListViewModel.getSubVideoIdFromNotifications(index: currentNotificationsIndex)
                                printLog("Current Notifications Index On Change-> \(currentNotificationsIndex) >> Image URL -> \(getCurrentNotificationImage)")
                                printLog("Video ID -> \(getCurrentNotificationVideoId) >> Sub Video Id -> \(getCurrentNotificationSubVideoId)")
                            }
                        }
                        .padding(.bottom,20)
                        .padding(.top,Constants.kWidth * 0.02)
                        .navigationDestination(isPresented: $isNavigateToInfoFromNotifications, destination: {
                            MovieInfoTvView(video_id: getCurrentNotificationVideoId,sub_video_id: getCurrentNotificationSubVideoId)
                        })
                    }
                    .frame(width: Constants.kWidth * 0.6)
                }
            }
        }
    }
        .padding(.leading,Constants.kWidth * 0.05)
        .onAppear(){
            printLog("Error onAppear notificationview onapper")
            
            notificationsListViewModel.callNotificationsList(viewCallBack: {}, viewErrorCallBack: {
                errorResponse in
                printLog("Error Response >>> \(errorResponse)")
            })
        }
    }
}

#Preview {
    NotificationsTvView()
}
