//
//  BaseView.swift
//  FridaayMobile
//
//  Created by InovatrikPc on 12/09/23.
//

import SwiftUI

protocol BaseView: View  {
    associatedtype AssocType: View
    var body: AssocType { get  }
    
}
