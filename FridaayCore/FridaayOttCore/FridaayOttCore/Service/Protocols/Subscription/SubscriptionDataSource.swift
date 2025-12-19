//
//  SubscriptionDataSource.swift
//  FridaayOttCore
//
//  Created by Inovatrik on 09/01/24.
//

import Foundation

protocol SubscriptionDataSource: AnyObject {
    
    //SUBSCRIPTION
    
    func subscriptionResponseModel()-> SubscriptionResponseModel
     
    func subscriptionItemsList(responseCallBack: @escaping ()->Void , errorResponseCallBack: @escaping (ErrorResponseModel)->Void)
    func postSaveSaveSubcriptionDetails(saveSubscriptionRequestModel:SaveSubscriptionRequestModel,responseCallBack: @escaping ()->Void , errorResponseCallBack: @escaping (ErrorResponseModel)->Void)
    
}
