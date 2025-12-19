//
//  SubscriptionRepository.swift
//  FridaayOttCore
//
//  Created by Inovatrik on 09/01/24.
//

import Foundation


class SubscriptionRepository: SubscriptionDataSource{
    
    @Inject
    var networkManager: NetworkProtocol!
    
    //NOTIFICATIONS
    var getsubscriptionResponseModel: SubscriptionResponseModel?
    
    
    func subscriptionResponseModel() -> SubscriptionResponseModel {
        return getsubscriptionResponseModel!
    }
    
    func subscriptionItemsList(responseCallBack: @escaping () -> Void, errorResponseCallBack: @escaping (ErrorResponseModel) -> Void) {
        networkManager?.arrayResponserequest(request: Router.performSubscriptionItemsList, type: ArrayResponseSource<SubscriptionResponseModelElement>.self, completionHandler: {result in
            self.getsubscriptionResponseModel = (result as? SubscriptionResponseModel)
            responseCallBack()
        }, completionErrorHandler: {errorData in
            errorResponseCallBack(errorData)
        }, isShowLoader: true,ignoreErrorCode: 0)
    }
    
    func postSaveSaveSubcriptionDetails(saveSubscriptionRequestModel:SaveSubscriptionRequestModel,responseCallBack: @escaping () -> Void, errorResponseCallBack: @escaping (ErrorResponseModel) -> Void) {
        print("payment success call called ")

        networkManager?.request(request: Router.saveUserSubcriptionDetails(saveSubscriptionRequestModel), type: ResponseSource<AppPaymentSaveResponseModel>.self, completionHandler: {result in
           print("payment success callback details \(result)")
            responseCallBack()
        }, completionErrorHandler:  {errorData in
            print("payment success  failded call  \(errorData)")
            errorResponseCallBack(errorData)}, isShowLoader: true,ignoreErrorCode: 0)
    }
}
