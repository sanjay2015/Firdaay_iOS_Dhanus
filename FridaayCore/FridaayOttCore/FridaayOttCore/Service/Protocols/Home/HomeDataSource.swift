//
//  AllBannerVideoDataSource.swift
//  FridaayOttCore
//
//  Created by Uthiramoorthy Manickam on 19/09/23.
//

import Foundation


protocol HomeDataSource: AnyObject {
    func allBannerVideoRepsonseModel() -> AllBannerResponseModelList
    
    func allBannerVideo(viewer_id: String,type: String,genres: String,device_id: String,responseCallBack: @escaping ()->Void , errorResponseCallBack: @escaping (ErrorResponseModel)->Void)
    
    func fetchVideoTypeRepsonseModel() -> FetchVideoTypeResponseModelList
    
    func fetchVideoType(responseCallBack: @escaping ()->Void , errorResponseCallBack: @escaping (ErrorResponseModel)->Void)
    
    func getVideoByIdRepsonseModel() -> GetVideoByIdResponseModel
    
    func getVideoById(viewer_id: String,video_id: String,sub_video_id: String,responseCallBack: @escaping ()->Void , errorResponseCallBack: @escaping (ErrorResponseModel)->Void)
    
    func videoByCategoryResponseModel() -> VideoByCategoryResponseModelList
    
    func videoByCategory(category_id: String,genres: String,type: String,viewer_id: String,pageCount:Int,limit:Int,responseCallBack: @escaping ()->Void , errorResponseCallBack: @escaping (ErrorResponseModel)->Void)
    
    func allCategoryListResponseModel() -> AllCategoryListResponseModelList
    
    func allCategoryList(genres: String,type: String,viewer_id: String,responseCallBack: @escaping ()->Void , errorResponseCallBack: @escaping (ErrorResponseModel)->Void)
    
    func allVideoGenresResponseModel() -> AllVideoGenresResponseModelList
    
    func allVideoGenres(responseCallBack: @escaping ()->Void , errorResponseCallBack: @escaping (ErrorResponseModel)->Void)
    
    //CATEGORY LIST WITH TYPE
    func allVideoGenresByTypeResponseModel() -> AllVideoGenresByTypeResponseModel
    
    func allVideoGenresType(categoryType: String, responseCallBack: @escaping ()->Void , errorResponseCallBack: @escaping (ErrorResponseModel)->Void)
    
    //ADD WISHLIST
    func postAddWishListResponseModel() -> AddWishListResponseModel
    
    func addWishList(sub_video_id: String,video_id: String,viewer_id: String,responseCallBack: @escaping ()->Void , errorResponseCallBack: @escaping (ErrorResponseModel)->Void)
    
    //REMOVE WISHLIST
    func deleteRemoveWishListResponseModel() -> RemoveWishListResponseModel
    
    func removeWishList(wishList_id: String,responseCallBack: @escaping ()->Void , errorResponseCallBack: @escaping (ErrorResponseModel)->Void)
    
    //SAVE VIDEO WATCH DETAILS
    func postSaveVideoWatchDetailsResponseModel() -> SaveVideoWatchDetailsResponseModel
   
    func getSaveVideoWatchDetails(viewer_id: String,video_id: String,sub_video_id: String,device_id: String,responseCallBack: @escaping ()->Void , errorResponseCallBack: @escaping (ErrorResponseModel)->Void)
}
