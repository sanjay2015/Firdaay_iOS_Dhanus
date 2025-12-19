//
//  NotificationsListView.swift
//  FridaayMobile
//
//  Created by Uthiramoorthy Manickam on 27/09/23.
//

import SwiftUI
import FridaayOttCore
import AVKit

struct NotificationsListView: View {
   
    @StateObject var notificationsListViewModel: NotificationsViewModel = NotificationsViewModel()
    @State var isNavigateToMovieInfoScreen = false
    @State  var currentNotificationsIndex: Int?
    @State  var getImageFromProfile:String = ""
    @Environment(\.dismiss) private var dismiss
    @State var isRecallApi = false
    @Environment(\.horizontalSizeClass) var horizontalSizeClass
    var body: some View {
        if UIDevice.current.userInterfaceIdiom == .pad {
        ZStack{
            Color.black
                .ignoresSafeArea()
            if(notificationsListViewModel.getNotificationsListCount().isEmpty){
                Text("No Notifications there..!")
                    .foregroundStyle(.white)
                    .font(.system(size: 24,weight: .bold))
            }
            else{
                ScrollView() {
                    ForEach(notificationsListViewModel.getNotificationsListCount().indices,id: \.self){notification in
                                Button(action: {
                                    currentNotificationsIndex = notification
                                    let videoId = self.notificationsListViewModel.getVideoIdFromNotifications(index: currentNotificationsIndex ?? 0)
                                    var subVideoId = self.notificationsListViewModel.getSubVideoIdFromNotifications(index: currentNotificationsIndex ?? 0)
                                    if(!videoId.isEmpty || !subVideoId.isEmpty){
                                        isNavigateToMovieInfoScreen = true
                                    }
                                }){
                                    HStack{
                                        ExtractedView(notificationsListViewModel: notificationsListViewModel, index: notification)
                                            .frame(width: Constants.kWidth * 0.28,height: Constants.kHeight * 0.27)
                                        VStack(alignment: .leading){
                                            Text(notificationsListViewModel.getNotificationMovieTitle(index: notification))
                                                .foregroundColor(.white)
                                                .font(.system(size: 22,weight: .bold))
                                                .padding(.leading,5)
                                                .padding(.bottom,10)
                                                .lineLimit(1)
                                                .multilineTextAlignment(.leading)
                                            Text(notificationsListViewModel.getNotificationMovieDescription(index: notification))
                                                .foregroundColor(.white)
                                                .font(.system(size: 18,weight: .semibold))
                                                .padding(.leading,5)
                                                .lineLimit(3)
                                                .multilineTextAlignment(.leading)
                                        }
                                    }
                                }
                                    .padding()
                                }
                            .padding(.top,20)
                    NavigationLink("", destination: MovieDetailUIView(video_id: self.notificationsListViewModel.getVideoIdFromNotifications(index: currentNotificationsIndex ?? 0),sub_video_id: self.notificationsListViewModel.getSubVideoIdFromNotifications(index: currentNotificationsIndex ?? 0),profileImage: getImageFromProfile, selectedEpisodeIndex: 0),isActive: $isNavigateToMovieInfoScreen)
                }
            }
            
        }
        .onAppear(){
            printLog("Error onAppear notificationview onapper")
            if(isRecallApi == false){
                notificationsListViewModel.callNotificationsList(viewCallBack: {}, viewErrorCallBack: {
                    errorResponse in
                    printLog("Error Response >>> \(errorResponse)")
                })
                isRecallApi = true
                printLog("Recall API status -> \(isRecallApi)")
            }

        }
        .navigationBarTitle("Notifications")
        .navigationBarHidden(false)
//        .navigationBarItems(leading: NotificationsNavBackButton(dismiss: self.dismiss))
        }else if horizontalSizeClass == .compact{
            ZStack{
                Color.black
                    .ignoresSafeArea()
                if(notificationsListViewModel.getNotificationsListCount().isEmpty){
                    Text("No Notifications there..!")
                        .foregroundStyle(.white)
                        .font(.system(size: 20,weight: .bold))
                }
                else{
                    ScrollView() {
                        ForEach(notificationsListViewModel.getNotificationsListCount().indices,id: \.self){notification in
                                    Button(action: {
                                        currentNotificationsIndex = notification
                                        let videoId = self.notificationsListViewModel.getVideoIdFromNotifications(index: currentNotificationsIndex ?? 0)
                                        var subVideoId = self.notificationsListViewModel.getSubVideoIdFromNotifications(index: currentNotificationsIndex ?? 0)
                                        if(!videoId.isEmpty || !subVideoId.isEmpty){
                                            isNavigateToMovieInfoScreen = true
                                        }
                                    }){
                                        HStack{
                                            ExtractedView(notificationsListViewModel: notificationsListViewModel, index: notification)
                                            VStack(alignment: .leading){
                                                Text(notificationsListViewModel.getNotificationMovieTitle(index: notification))
                                                    .foregroundColor(.white)
                                                    .font(.system(size: 18,weight: .bold))
                                                    .padding(.leading,5)
                                                    .padding(.bottom,10)
                                                    .lineLimit(1)
                                                    .multilineTextAlignment(.leading)
                                                Text(notificationsListViewModel.getNotificationMovieDescription(index: notification))
                                                    .foregroundColor(.white)
                                                    .font(.system(size: 16,weight: .semibold))
                                                    .padding(.leading,5)
                                                    .lineLimit(3)
                                                    .multilineTextAlignment(.leading)
                                            }
                                        }
                                    }
                                        .padding()
                                    }
                                .padding(.top,20)
                        NavigationLink("", destination: MovieDetailUIView(video_id: self.notificationsListViewModel.getVideoIdFromNotifications(index: currentNotificationsIndex ?? 0),sub_video_id: self.notificationsListViewModel.getSubVideoIdFromNotifications(index: currentNotificationsIndex ?? 0),profileImage: getImageFromProfile, selectedEpisodeIndex: 0),isActive: $isNavigateToMovieInfoScreen)
                    }
                }
                
            }
            .onAppear(){
                printLog("Error onAppear notificationview onapper")
                if(isRecallApi == false){
                    notificationsListViewModel.callNotificationsList(viewCallBack: {}, viewErrorCallBack: {
                        errorResponse in
                        printLog("Error Response >>> \(errorResponse)")
                    })
                    isRecallApi = true
                    printLog("Recall API status -> \(isRecallApi)")
                }

            }
            .navigationBarTitle("Notifications")
            .navigationBarHidden(false)
    //        .navigationBarItems(leading: NotificationsNavBackButton(dismiss: self.dismiss))

        }
}
}

struct NotificationsNavBackButton: View {
    let dismiss: DismissAction
    
    var body: some View {
        Button(action: {
            dismiss()
        }) {
            HStack{
                Image(systemName: "chevron.backward")
                    .resizable()
                    .foregroundColor(.white)
                    .frame(width: 12,height: 18)
                    .scaledToFit()
                    .padding(.trailing,5)
                    .font(Font.title.weight(.semibold))
                Text("Notifications")
                    .foregroundColor(.white)
                    .font(.system(size: 16,weight: .light))
                
            }
            
        }
    }
}
struct NotificationsListView_Previews: PreviewProvider {
    static var previews: some View {
        NotificationsListView()
    }
}

struct ExtractedView: View {
     var notificationsListViewModel: NotificationsViewModel = NotificationsViewModel()
    var index:Int
    var body: some View {
            AsyncImage(url: URL(string: "\(notificationsListViewModel.getNotificationBannerImage(index: index))")){phase in
              
                switch phase {
                case .empty:
                    EmptyView()
                    CardShimmer()
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                        .frame(width: 180,height: 110)
                        .padding(.leading,10)
                        .padding(.bottom,10)
                    
                case .success(let image):
                    image
                        .resizable()
                        .scaledToFill()
                        .frame(width: 180,height: 110)
                        .clipped()
                        .padding(.bottom,0)
                        .padding(.top,0)
                    
                case .failure:
                    EmptyView()
//                    CardShimmer()
//                        .clipShape(RoundedRectangle(cornerRadius: 8))
//                        .frame(width: 160,height: 80)
//                        .padding(.leading,10)
//                        .padding(.bottom,10)
//                        .padding()
                @unknown default:
                    EmptyView()
                }
            }
        .padding(.trailing,10)
    }
}
