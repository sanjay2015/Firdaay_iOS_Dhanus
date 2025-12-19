//
//  NotificationsRepository.swift
//  FridaayOttCore
//
//  Created by Uthiramoorthy on 27/09/23.
//

import Foundation

class NotificationsRepository: NotificationsDataSource{
    
    @Inject
    var networkManager: NetworkProtocol!
    
    //NOTIFICATIONS
    var getNotificationsResponseModel: NotificationsResponseModel?
    
    //NOTIFICATIONS
    func notificationsResponseModel() -> NotificationsResponseModel {
        return getNotificationsResponseModel!
    }
    //NOTIFICATIONS REPO
    func notificationsList(responseCallBack: @escaping () -> Void, errorResponseCallBack: @escaping (ErrorResponseModel) -> Void) {
        networkManager?.arrayResponserequest(request: Router.performNotificationsList, type: ArrayResponseSource<NotificationsResponseModelElement>.self, completionHandler: {result in
            self.getNotificationsResponseModel = (result as? NotificationsResponseModel)
            responseCallBack()
        }, completionErrorHandler: {errorData in
            errorResponseCallBack(errorData)
        }, isShowLoader: true,ignoreErrorCode: 0)
    }
}

