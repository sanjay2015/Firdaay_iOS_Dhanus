//
//  ContentTvView.swift
//  FridaayTv
//
//  Created by Inovatrik on 31/01/24.
//

import SwiftUI
import AVKit
import FridaayOttCore

struct ContentTvView: View {
    let player = AVPlayer()
    @State var isNavigateToSignIn: Bool = false
    @FocusState private var nameInFocus: Bool
    
    var body: some View {
        NavigationStack{
            ZStack{
                PlayerView(player: player,videoURL: URL(string: "https://fridaay.s3.ap-south-1.amazonaws.com/trailer/MAYAKUMARI_TRAILER.mp4")!)
                    .frame(width: Constants.kWidth,height: Constants.kHeight)
                    .onAppear(){
                        player.play()
                        printLog("Content screen player appear called >>>>")
                    }
                    .onDisappear(){
                        player.pause()
                        printLog("Content screen player disappear called >>>>")
                    }
                    VStack {
                        Spacer()
                        HStack{
//                            Button(action: {}){
//                                Text("Privacy")
//                                    .font(.system(size: 16,weight: .semibold))
//                                    .foregroundStyle(.white)
//                            } 
//                            .focused($nameInFocus)
                            Spacer()
                            Button(action: {
                                isNavigateToSignIn = true
                            }){
                                Text("Sign In")
                                    .font(.system(size: 16,weight: .semibold))
                                    .foregroundStyle(.white)
                            }
                            .focusSection()
                            .focused($nameInFocus)
//                            Button(action: {}){
//                                Text("Getting Started")
//                                    .font(.system(size: 16,weight: .semibold))
//                                    .foregroundStyle(.white)
//                            }
//                            .focusSection()
                        }
                        .focusSection()
                        .padding(.trailing,80)
                        .padding(.leading,Constants.kWidth * 0.05)
                    }
                    .focusSection()
                    .padding(.bottom,Constants.kHeight * 0.10)
            }
            .navigationDestination(isPresented: $isNavigateToSignIn, destination: {
                SignInTvView()
            })
        }
        .onAppear {
            player.play()
            printLog("Content Tv View On Appear called >>>")
          DispatchQueue.main.asyncAfter(deadline: .now() + 0.75) {
            self.nameInFocus = true
          }
        }
    }
}

struct PlayerView: UIViewControllerRepresentable {
    
    let player: AVPlayer
    let videoURL: URL
    //    @State var url: URL
    
    class Coordinator: NSObject {
        var parent: PlayerView
        
        init(parent: PlayerView) {
            self.parent = parent
        }
        
    }
    
    func makeUIViewController(context: Context) -> AVPlayerViewController {
        let viewController = AVPlayerViewController()
        let player = AVPlayer(url: videoURL)
        viewController.player = player
        
        // Add a button to toggle mute state
        //        let muteButton = UIButton(type: .system)
        //        muteButton.setImage(UIImage(systemName: isMuted ? "speaker.slash.fill" : "speaker.fill"), for: .normal)
        //        muteButton.addTarget(context.coordinator, action: #selector(Coordinator.toggleMute), for: .touchUpInside)
        //        viewController.view.addSubview(muteButton)
        //        muteButton.translatesAutoresizingMaskIntoConstraints = false
        //        muteButton.trailingAnchor.constraint(equalTo: viewController.view.trailingAnchor, constant: -16).isActive = true
        //        muteButton.topAnchor.constraint(equalTo: viewController.view.topAnchor, constant: 16).isActive = true
        
        context.coordinator.parent = self
        viewController.showsPlaybackControls = false
        player.automaticallyWaitsToMinimizeStalling = false
        player.play()
        player.isMuted = true
 
        return viewController
    }
    
    func updateUIViewController(_ uiViewController: AVPlayerViewController, context: Context) {
        //           uiViewController.player?.isMuted = isMuted
    }
    
    func makeCoordinator() -> Coordinator {
        Coordinator(parent: self)
    }
}

#Preview {
    ContentTvView()
}
