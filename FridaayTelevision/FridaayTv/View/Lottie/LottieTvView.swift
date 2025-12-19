//
//  LottieTvView.swift
//  FridaayTv
//
//  Created by Inovatrik on 31/01/24.
//

import SwiftUI
import Lottie

struct LottieTvView: UIViewRepresentable {
    
    typealias UIViewType = UIView
    var filename : String
    
    func makeUIView(context:
        UIViewRepresentableContext<LottieTvView>)-> UIView {
             let view = UIView(frame: .zero)
             let animationView = LottieAnimationView()
            let animation = LottieAnimation.named(filename)
             animationView.animation = animation
             animationView.contentMode =  .scaleAspectFit
             animationView.play()
             animationView.play(fromProgress: 0, //Start
                                toProgress: 1, //End
                                loopMode: LottieLoopMode.repeat(1),//Number of Times
                                completion: { (finished) in
                                 if finished {
                                     print("Animation Complete")
                                   } else {
                                  print("Animation cancelled")
                                  }
                               })
            animationView.translatesAutoresizingMaskIntoConstraints = false
            view.addSubview(animationView)
            
            NSLayoutConstraint.activate([animationView.widthAnchor.constraint(equalTo:view.widthAnchor),
            animationView.heightAnchor.constraint(equalTo:view.heightAnchor)])
           
            return view
          }
    
        func updateUIView( _ uiView: UIView, context:
            UIViewRepresentableContext<LottieTvView>){
                }
          }


struct LottieTvView_Previews: PreviewProvider {
    static var previews: some View {
        LottieTvView(filename: "fridaay_logo")
    }
}
