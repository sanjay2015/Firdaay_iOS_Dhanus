//
//  MyWishListRepository.swift
//  FridaayOttCore
//
//  Created by Uthiramoorthy Manickam on 21/09/23.
//

import Foundation


class MyWishListRepository: MyWishListDataSource {
    
    
    
    @Inject
    private var networkManager: NetworkProtocol!
    //MY WISHLIST
    var getMyWishListReponseModel: FetchListResponseModel?
    
    //MY WISHLIST
    func myWishListReponseModel()-> FetchListResponseModel{
        return getMyWishListReponseModel!
    }
    
    //MY WISHLIST REPO
    func myWishList(myWishListViewerId:String,responseCallBack: @escaping () -> Void, errorResponseCallBack: @escaping (ErrorResponseModel) -> Void){
        networkManager?.arrayResponserequest(request: Router.performFetchList(myWishListViewerId), type: ArrayResponseSource<FetchListResponseModelElement>.self, completionHandler: {result in
            self.getMyWishListReponseModel = (result as? FetchListResponseModel)
            responseCallBack()
        }, completionErrorHandler:  {errorData in errorResponseCallBack(errorData)}, isShowLoader: true,ignoreErrorCode: 202)
    }
    
}
