//
//  ProgressView.swift
//  FridaayMobile
//
//  Created by InovatrikPc on 04/09/23.
//

import Foundation
import SwiftUI



struct ProgressViewLoader: View {
    
    var body: some View {
        ZStack() {
            ProgressView ().tint(.gray).frame(alignment: .center).controlSize(.large)
        }
        .background(.clear)
    }
}


struct showProgressView: PreviewProvider {
    static var previews: some View {
        ProgressViewLoader()
    }
}
