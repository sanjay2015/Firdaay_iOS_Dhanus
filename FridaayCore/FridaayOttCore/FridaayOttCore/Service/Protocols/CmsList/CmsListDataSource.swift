//
//  CmsListDataSource.swift
//  FridaayOttCore
//
//  Created by Inovatrik on 05/03/24.
//

import Foundation

protocol CmsListDataSource: AnyObject {
    
    //SUBSCRIPTION
    
    func cmsListResponseModel()-> CMSListResponseModel
     
    func fetchCmsList(responseCallBack: @escaping ()->Void , errorResponseCallBack: @escaping (ErrorResponseModel)->Void)
}
