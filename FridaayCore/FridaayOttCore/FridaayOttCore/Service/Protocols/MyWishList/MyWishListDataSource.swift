//
//  MyWishListDataSource.swift
//  FridaayOttCore
//
//  Created by Uthiramoorthy Manickam on 21/09/23.
//

import Foundation

protocol MyWishListDataSource: AnyObject {
    
    //MY WISHLIST
    func myWishListReponseModel()-> FetchListResponseModel
     
    func myWishList(myWishListViewerId:String,responseCallBack: @escaping ()->Void , errorResponseCallBack: @escaping (ErrorResponseModel)->Void)
}
