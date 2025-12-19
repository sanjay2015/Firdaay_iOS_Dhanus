//
//  SignOutRepository.swift
//  FridaayOttCore
//
//  Created by Inovatrik on 26/07/24.
//

import Foundation

class SignOutRepository: SignOutDataSource{
    
    @Inject
    var networkManager: NetworkProtocol!
    
    var getSignOutResponseModel: SignOutReponseModel?
    
    
    func signOutResponseModel() -> SignOutReponseModel? {
        return getSignOutResponseModel
    }
    
    func signOut(responseCallBack: @escaping () -> Void, errorResponseCallBack: @escaping (ErrorResponseModel) -> Void) {
        networkManager?.request(request: Router.performSignOut, type: ResponseSource<SignOutReponseModel>.self, completionHandler: {result in
            self.getSignOutResponseModel = (result as? SignOutReponseModel)
            printLog("SignOut Repository")
            responseCallBack()
        }, completionErrorHandler: {errorData in
            errorResponseCallBack(errorData)
            printLog("SignOut Repository \(errorData)")
        }, isShowLoader: true, ignoreErrorCode: 0)
    }
    
}
