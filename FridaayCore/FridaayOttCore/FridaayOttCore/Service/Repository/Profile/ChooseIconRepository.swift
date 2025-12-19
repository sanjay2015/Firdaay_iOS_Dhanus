//
//  ChooseIconRepository.swift
//  FridaayOttCore
//
//  Created by Uthiramoorthy Manickam on 11/09/23.
//

import Foundation

class ChooseIconRepository: ChooseIconDataSource {
    @Inject
    private var netWorkProtocol: NetworkProtocol!
    public  var chooseIconResponseModel: ChooseIconResponse?
    
    public func getChooseIconReponseModel() -> ChooseIconResponse{
        return chooseIconResponseModel ?? []
    }
    
    func chooseProfileIcon(responseCallBack: @escaping () -> Void, errorResponseCallBack: @escaping (ErrorResponseModel) -> Void) {
        print("Trigger ChooseIconRepository")
        netWorkProtocol?.arrayResponserequest(request: Router.performChooseIcon, type: ArrayResponseSource<ChooseIconResponseElement>.self, completionHandler: {result in
            print("Choose Icon result >>>>\(result)")
            self.chooseIconResponseModel = (result as! ChooseIconResponse)
            responseCallBack()
            
        }, completionErrorHandler: {errorData in errorResponseCallBack(errorData)
            print("Error Section>>> \(errorData )")
        }, isShowLoader: true,ignoreErrorCode: 0)
    }
}
