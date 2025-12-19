//
//  NotificationsDataSource.swift
//  FridaayOttCore
//
//  Created by Uthiramoorthy on 27/09/23.
//

import Foundation


protocol NotificationsDataSource: AnyObject {
    
    //NOTIFICATIONS
    
    func notificationsResponseModel()-> NotificationsResponseModel
     
    func notificationsList(responseCallBack: @escaping ()->Void , errorResponseCallBack: @escaping (ErrorResponseModel)->Void)
}
