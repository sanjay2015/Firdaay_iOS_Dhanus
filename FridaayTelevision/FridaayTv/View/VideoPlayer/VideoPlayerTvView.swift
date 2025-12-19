//
//  VideoPlayerTvView.swift
//  FridaayTv
//
//  Created by Dhanush  on 17/01/25.
//

import SwiftUI
import AVKit
import FridaayOttCore

struct VideoPlayerTvView: View {
    let videoURL: URL
    @Environment(\.dismiss) private var dismiss
    @State public var isNavigateToHome: Bool = false
    @State private var isPlaying = true
    
    var body: some View {
        ZStack(alignment: .topLeading) {
            VideoPlayerViewController(videoURL: videoURL, isPlaying: $isPlaying)
                .edgesIgnoringSafeArea(.all)
                .navigationDestination(isPresented: $isNavigateToHome){
                    HomeTvView()
                }
                .onDisappear(){
                    isPlaying = false
                }
            
                        // Back Button
                        Button(action: {
                            dismiss()
                        }) {
                            Image(systemName: "chevron.left")
                                .foregroundColor(.white)
                                .padding()
//                                .background(Circle().fill(Color.black.opacity(0.7)))
                        }
                        .padding()
                .focusable()
        }
        .onExitCommand(){
            isNavigateToHome = true
            printLog("Video Player onExitCommand called >>>>")
        }
    }
}


struct VideoPlayerViewController: UIViewControllerRepresentable {
    
    let videoURL: URL
    @Binding var isPlaying: Bool

    func makeUIViewController(context: Context) -> AVPlayerViewController {
        let playerViewController = AVPlayerViewController()
        let player = AVPlayer(url: videoURL)
        playerViewController.player = player
        playerViewController.showsPlaybackControls = true // Show playback controls
        if isPlaying {
            player.play() // Auto-start playback
        }
        return playerViewController
    }

    func updateUIViewController(_ uiViewController: AVPlayerViewController, context: Context) {
        guard let player = uiViewController.player else { return }
        if isPlaying {
            player.play()
        } else {
            player.pause()
        }
    }

    static func dismantleUIViewController(_ uiViewController: AVPlayerViewController, coordinator: Context) {
        uiViewController.player?.pause() // Stop playback when the view is dismissed
        uiViewController.player = nil // Release the player
    }
    
    // Required `Coordinator` implementation, even if not used
       class Coordinator {}

       func makeCoordinator() -> Coordinator {
           Coordinator()
       }
    
}





#Preview {
    VideoPlayerTvView(videoURL: URL(string: "") ??  URL(string: "")!)
}
