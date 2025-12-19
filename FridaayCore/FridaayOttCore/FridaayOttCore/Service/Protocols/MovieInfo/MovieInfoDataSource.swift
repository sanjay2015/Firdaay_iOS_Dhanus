//
//  MovieInfoDataSource.swift
//  FridaayOttCore
//
//  Created by Uthiramoorthy Manickam on 21/09/23.
//

import Foundation

protocol MovieInfoDataSource: AnyObject {
    
    //GET SIMILIAR VIDEO
    func getSimiliarVideoResponseModel() -> GetSimiliarVideoResponseModel
    
    func getSimiliarVideo(category_id: String,video_id: String,viewer_id: String,responseCallBack: @escaping ()->Void , errorResponseCallBack: @escaping (ErrorResponseModel)->Void)
    
    //ADD WISHLIST
    func postAddWishListResponseModel() -> AddWishListResponseModel
    
    func addWishList(sub_video_id: String,video_id: String,viewer_id: String,responseCallBack: @escaping ()->Void , errorResponseCallBack: @escaping (ErrorResponseModel)->Void)
    
    //REMOVE WISHLIST
    func deleteRemoveWishListResponseModel() -> RemoveWishListResponseModel
    
    func removeWishList(wishList_id:String,responseCallBack: @escaping ()->Void , errorResponseCallBack: @escaping (ErrorResponseModel)->Void)
    
    //LIKE UNLIKE LOVE
    func likeUnlikeLoveRepsonseModel() -> LikeUnlikeLoveResponseModel
    
    func likeUnlikeLove(action_type: String,sub_video_id: String,video_id: String,viewer_id: String,responseCallBack: @escaping ()->Void , errorResponseCallBack: @escaping (ErrorResponseModel)->Void)
    
    //GET VIDEO BY ID
    func getMovieInfoVideoByIdRepsonseModel() -> MovieInfoGetVideoByIdResponseModel
    
    func getMovieInfoVideoById(viewer_id: String,video_id: String,sub_video_id: String,device_id: String,responseCallBack: @escaping ()->Void , errorResponseCallBack: @escaping (ErrorResponseModel)->Void)
    
    //SAVE VIDEO WATCH DETAILS
    func postSaveVideoWatchDetailsResponseModel() -> SaveVideoWatchDetailsResponseModel
    
    func getSaveVideoWatchDetails(viewer_id: String,video_id: String,sub_video_id: String, responseCallBack: @escaping ()->Void , errorResponseCallBack: @escaping (ErrorResponseModel)->Void)
    
}
