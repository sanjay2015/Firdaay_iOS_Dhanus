//
//  ParentVIew.swift
//  FridaayMobile
//
//  Created by InovatrikPc on 01/09/23.
//

import Foundation
import SwiftUI


struct ParentView: View {
    @State var showLoader:Bool = true
    
    var hitLoader:Bool?
   // var mainView:UIViewController?
   
    func showLoaderView(show:Bool)
    {
        print("value show loder hitted \(show)")
        showLoader = show
    }
    var body: some View {
        ProgressView().tint(.red).frame(width: 500,height: 500,alignment: .center)
    }
}


struct ParentViewInit: PreviewProvider {
    static var previews: some View {
        ParentView()
    }
}
