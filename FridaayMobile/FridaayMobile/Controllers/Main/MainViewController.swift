//
//  MainTabViewController.swift
//  MissionOTT
//
//  Created by Ishika Gupta on 02/03/2023.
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
