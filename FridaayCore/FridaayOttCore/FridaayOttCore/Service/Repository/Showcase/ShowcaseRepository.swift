//
//  ShowcaseRepository.swift
//  FridaayOttCore
//
//  Created by Inovatrik on 08/03/24.
//

import Foundation

class ShowcaseRepository: ShowcaseDataSource{
    
    @Inject
    var networkManager: NetworkProtocol!
    
    
    var getShowcaseImageUrls: ShowcaseResponseModel?
    
    func showcaseResponseModel() -> ShowcaseResponseModel {
        return getShowcaseImageUrls!
    }
    
    func showcaseImageUrls(responseCallBack: @escaping () -> Void, errorResponseCallBack: @escaping (ErrorResponseModel) -> Void) {
        networkManager?.arrayResponserequest(request: Router.performShowcaseImages, type: ArrayResponseSource<ShowcaseResponseModelElement>.self, completionHandler: {result in
            self.getShowcaseImageUrls = (result as? ShowcaseResponseModel)
            responseCallBack()
        }, completionErrorHandler: {errorData in
            errorResponseCallBack(errorData)
        }, isShowLoader: true,ignoreErrorCode: 0)
        
    }
}
