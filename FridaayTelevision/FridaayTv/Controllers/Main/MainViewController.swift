//
//  MainViewController.swift
//  FridaayTv
//
//  Created by Inovatrik on 21/11/23.
//

import UIKit
import SwiftUI
import FridaayOttCore

var mainNavigationController: UINavigationController = UINavigationController()
class MainTabViewController: UITabBarController {
    let parentView : any View = ParentView()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = ColorTheme.viewBackground//.systemMint
        
    }
}
