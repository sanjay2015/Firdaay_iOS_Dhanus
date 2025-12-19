//
//  ShowcaseDataSource.swift
//  FridaayOttCore
//
//  Created by Inovatrik on 08/03/24.
//

import Foundation

protocol ShowcaseDataSource: AnyObject {
    
    //SUBSCRIPTION
    
    func showcaseResponseModel()-> ShowcaseResponseModel
     
    func showcaseImageUrls(responseCallBack: @escaping ()->Void , errorResponseCallBack: @escaping (ErrorResponseModel)->Void)
}
