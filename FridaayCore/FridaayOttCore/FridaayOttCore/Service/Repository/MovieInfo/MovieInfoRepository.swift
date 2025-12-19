//
//  MovieInfoRepository.swift
//  FridaayOttCore
//
//  Created by Uthiramoorthy Manickam on 21/09/23.
//

import Foundation


class MovieInfoRepository: MovieInfoDataSource {
    
    
    @Inject
    private var networkManager: NetworkProtocol!
    //GET SIMILIAR VIDEO
    var postGetSimiliarVideoResponseModel: GetSimiliarVideoResponseModel?
    //ADD WISH LIST
    var addWishListResponseModel: AddWishListResponseModel?
    //REMOVE WISHLIST
    var removeWishListResponseModel: RemoveWishListResponseModel?
    //LIKE UNLIKE LOVE
    var likeUnlikeLoveResponseModel: LikeUnlikeLoveResponseModel?
    //GET VIDEO BY ID
    var movieInfoGetVideoByVideoResponseModel: MovieInfoGetVideoByIdResponseModel?
    //SAVE VIDEO WATCH DETAILS
    var saveVideoWatchDetailsResponseModel: SaveVideoWatchDetailsResponseModel?
    
    
    
    func getSimiliarVideoResponseModel() -> GetSimiliarVideoResponseModel {
        return postGetSimiliarVideoResponseModel!
    }
    
    func postAddWishListResponseModel() -> AddWishListResponseModel {
        return addWishListResponseModel!
    }
    
    func deleteRemoveWishListResponseModel() -> RemoveWishListResponseModel {
        return removeWishListResponseModel!
    }
    
    func likeUnlikeLoveRepsonseModel() -> LikeUnlikeLoveResponseModel {
        return likeUnlikeLoveResponseModel!
    }
    
    func getMovieInfoVideoByIdRepsonseModel() -> MovieInfoGetVideoByIdResponseModel {
        return movieInfoGetVideoByVideoResponseModel!
    }
    
    func postSaveVideoWatchDetailsResponseModel() -> SaveVideoWatchDetailsResponseModel {
        return saveVideoWatchDetailsResponseModel!
    }
    
    
    func getSimiliarVideo(category_id: String, video_id: String, viewer_id: String, responseCallBack: @escaping () -> Void, errorResponseCallBack: @escaping (ErrorResponseModel) -> Void) {
        print("Trigger Get Similiar Video Repository>> \(video_id)>> \(category_id)")
                let getSimiliarVideoRequestModel = GetSimiliarVideoRequestModel(category_id: category_id, video_id: video_id, viewer_id: viewer_id)
        print("Trigger Get Similiar Video Repository>> after\(video_id)>> \(category_id)")

                networkManager?.arrayResponserequest(request: Router.performGetSimiliarVideo(getSimiliarVideoRequestModel), type: ArrayResponseSource<GetSimiliarVideoResponseModelElement>.self, completionHandler: {result in
                    self.postGetSimiliarVideoResponseModel = (result as? GetSimiliarVideoResponseModel)
                    responseCallBack()
                }, completionErrorHandler:  {errorData in errorResponseCallBack(errorData)}, isShowLoader: true,ignoreErrorCode: 0)
    }
    
    
    
    func addWishList(sub_video_id: String, video_id: String, viewer_id: String, responseCallBack: @escaping () -> Void, errorResponseCallBack: @escaping (ErrorResponseModel) -> Void) {
        print("Trigger Add WishList Repository")
               let addWishListRequestModel = AddWishListRequestModel(sub_video_id: sub_video_id, video_id: video_id, viewer_id: viewer_id)
               
               networkManager.request(request: Router.performAddWishList(addWishListRequestModel), type: ResponseSource<AddWishListResponseModel>.self, completionHandler: {result in
                   self.addWishListResponseModel = (result as? AddWishListResponseModel)
                   responseCallBack()
               },completionErrorHandler:  {errorData in errorResponseCallBack(errorData)}, isShowLoader: true,ignoreErrorCode: 0)
    }
    
    
    
    func removeWishList(wishList_id:String,responseCallBack: @escaping () -> Void, errorResponseCallBack: @escaping (ErrorResponseModel) -> Void) {
        print("Trigger Remove WishList Repository")
                networkManager.request(request: Router.performRemoveWishList(wishList_id), type: ResponseSource<RemoveWishListResponseModel>.self, completionHandler: {result in
                    self.removeWishListResponseModel = (result as? RemoveWishListResponseModel)
                    responseCallBack()
                }, completionErrorHandler:  {errorData in errorResponseCallBack(errorData)}, isShowLoader: true,ignoreErrorCode: 0)
    }
    
    
    
    func likeUnlikeLove(action_type: String,sub_video_id: String, video_id: String, viewer_id: String, responseCallBack: @escaping () -> Void, errorResponseCallBack: @escaping (ErrorResponseModel) -> Void) {
        print("Trigger Like UnLike Love Repository")
                let likeUnlikeLoveRequestModel = LikeUnlikeLoveRequestModel(action_type: action_type,sub_video_id: sub_video_id, video_id: video_id, viewer_id: viewer_id)
                networkManager.request(request: Router.performLikeUnlikeLove(likeUnlikeLoveRequestModel), type: ResponseSource<LikeUnlikeLoveResponseModel>.self, completionHandler: {result in
                    self.likeUnlikeLoveResponseModel = (result as? LikeUnlikeLoveResponseModel)
                    responseCallBack()
                }, completionErrorHandler:  {errorData in errorResponseCallBack(errorData)}, isShowLoader: true,ignoreErrorCode: 0)
    }
    
    func getMovieInfoVideoById(viewer_id: String, video_id: String, sub_video_id: String,device_id:String, responseCallBack: @escaping () -> Void, errorResponseCallBack: @escaping (ErrorResponseModel) -> Void) {
        print("Trigger Get Video By Id Repository")
        let movieInfoGetVideoByIdRequestModel = MovieInfoGetVideoByIdRequestModel(viewer_id: viewer_id, video_id: video_id, sub_video_id: sub_video_id, device_id:device_id)
        networkManager.request(request: Router.performMovieInfoGetVideoById(movieInfoGetVideoByIdRequestModel), type: ResponseSource<MovieInfoGetVideoByIdResponseModel>.self, completionHandler: {result in
            self.movieInfoGetVideoByVideoResponseModel = (result as? MovieInfoGetVideoByIdResponseModel)
            responseCallBack()
        }, completionErrorHandler:  {errorData in errorResponseCallBack(errorData)}, isShowLoader: true,ignoreErrorCode: 0)
    }
    
    
    func getSaveVideoWatchDetails(viewer_id : String, video_id: String, sub_video_id : String, responseCallBack: @escaping () -> Void, errorResponseCallBack: @escaping (ErrorResponseModel) -> Void) {
        print("Trigger Get Save Video Watch Details Repository>> \(video_id)")
        let saveVideoWatchDetailsRequestModel = SaveVideoWatchDetailsRequestModel(viewer_id: viewer_id, video_id: video_id, sub_video_id: sub_video_id)
        print("Trigger Get Save Video Watch Details  Repository>> after\(video_id)>>")

                networkManager?.request(request: Router.performSaveVideoWatchDetails(saveVideoWatchDetailsRequestModel), type: ResponseSource<SaveVideoWatchDetailsResponseModel>.self, completionHandler: {result in
                    self.saveVideoWatchDetailsResponseModel = (result as? SaveVideoWatchDetailsResponseModel)
                    responseCallBack()
                }, completionErrorHandler:  {errorData in errorResponseCallBack(errorData)}, isShowLoader: true,ignoreErrorCode: 0)
    }
    
}
