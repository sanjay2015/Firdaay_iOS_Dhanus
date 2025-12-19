//
//  CommonUtils.swift
//  FridaayOttCore
//
//  Created by Inovatrik on 02/05/24.
//

import Foundation
import UIKit

public func reDirectUrl(_ params:String,callBack:(Bool)->Void){
    print(params)
    if let url = URL(string: params) {
    if UIApplication.shared.canOpenURL(url) {
     UIApplication.shared.open(url, options: [:], completionHandler: {item in
                                            print("  Naigition reutunr from browser in \(item) ")

                                        })
        callBack(true)
                                    }
                                }
}
