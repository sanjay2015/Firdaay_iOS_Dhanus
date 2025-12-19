//
//  CmsListRepository.swift
//  FridaayOttCore
//
//  Created by Inovatrik on 05/03/24.
//

import Foundation

class CmsListRepository: CmsListDataSource{
   
    @Inject
    var networkManager: NetworkProtocol!
    
    var getCmsListResponseModel: CMSListResponseModel?
    
    func cmsListResponseModel() -> CMSListResponseModel {
        return getCmsListResponseModel!
    }
    
    func fetchCmsList(responseCallBack: @escaping () -> Void, errorResponseCallBack: @escaping (ErrorResponseModel) -> Void) {
        networkManager?.arrayResponserequest(request: Router.performCmsList, type: ArrayResponseSource<CMSListResponseModelElement>.self, completionHandler: {result in
            self.getCmsListResponseModel = (result as? CMSListResponseModel)
            responseCallBack()
        }, completionErrorHandler: {errorData in
            errorResponseCallBack(errorData)
        }, isShowLoader: true,ignoreErrorCode: 0)
    }
    
}
