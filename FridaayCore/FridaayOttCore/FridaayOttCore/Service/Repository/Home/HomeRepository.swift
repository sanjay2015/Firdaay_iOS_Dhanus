//
//  GetVideoTypeRepository.swift
//  FridaayOttCore
//
//  Created by Uthiramoorthy Manickam on 19/09/23.
//

import Foundation


class HomeRepository: HomeDataSource {

    
   
   
    @Inject
    private var networkManager: NetworkProtocol!
    
    var postAllBannerVideoResponseModel: AllBannerResponseModelList?
    var getFetchVideoTypeResponseModel: FetchVideoTypeResponseModelList?
    var postGetVideoByIdRepsonseModel: GetVideoByIdResponseModel?
    var postGetVideoByCategoryRepsonseModel: VideoByCategoryResponseModelList?
    var postGetAllCategoryListRepsonseModel: AllCategoryListResponseModelList?
    var getAllVideoGenresRepsonseModel: AllVideoGenresResponseModelList?
    var getAllVideoGenresByTypeRepsonseModel: AllVideoGenresByTypeResponseModel?
    //ADD WISH LIST
    var addWishListResponseModel: AddWishListResponseModel?
    //REMOVE WISHLIST
    var removeWishListResponseModel: RemoveWishListResponseModel?
    //SAVE VIDEO WATCH DETAILS
    var saveVideoWatchDetailsResponseModel: SaveVideoWatchDetailsResponseModel?

    
    func fetchVideoTypeRepsonseModel() -> FetchVideoTypeResponseModelList {
        return getFetchVideoTypeResponseModel!
    }
    
    func getVideoByIdRepsonseModel() -> GetVideoByIdResponseModel {
        return postGetVideoByIdRepsonseModel!
    }
    
    func allBannerVideoRepsonseModel() -> AllBannerResponseModelList {
        return postAllBannerVideoResponseModel!
    }
    
    func videoByCategoryResponseModel() -> VideoByCategoryResponseModelList {
        return postGetVideoByCategoryRepsonseModel!
    }
    
    func allCategoryListResponseModel() -> AllCategoryListResponseModelList {
        return postGetAllCategoryListRepsonseModel!
    }
    func allVideoGenresResponseModel() -> AllVideoGenresResponseModelList {
        return getAllVideoGenresRepsonseModel!
    }
    func allVideoGenresByTypeResponseModel() -> AllVideoGenresByTypeResponseModel {
        return getAllVideoGenresByTypeRepsonseModel!
    }
    
    func postAddWishListResponseModel() -> AddWishListResponseModel {
        return addWishListResponseModel!
    }
    
    func deleteRemoveWishListResponseModel() -> RemoveWishListResponseModel {
        return removeWishListResponseModel!
    }
    
    func postSaveVideoWatchDetailsResponseModel() -> SaveVideoWatchDetailsResponseModel {
        return saveVideoWatchDetailsResponseModel!
    }
    
    func allBannerVideo(viewer_id: String, type: String, genres: String,device_id: String, responseCallBack: @escaping () -> Void, errorResponseCallBack: @escaping (ErrorResponseModel) -> Void) {
        print("Trigger AllBannerVideoRepository")
        let allBannerVideoRequestModel = AllBannerVideoRequestModel(viewer_id: viewer_id, type: type, genres: genres, device_id: device_id)
        
        networkManager.arrayResponserequest(request: Router.peformAllBannerVideo(allBannerVideoRequestModel), type: ArrayResponseSource<AllBannerVideoReponseModel>.self, completionHandler: {result in
            self.postAllBannerVideoResponseModel = (result as? AllBannerResponseModelList)
            responseCallBack()
        }, completionErrorHandler: {errorData in errorResponseCallBack(errorData)}, isShowLoader: false,ignoreErrorCode: 0)
    }
    
   
    func fetchVideoType(responseCallBack: @escaping () -> Void, errorResponseCallBack: @escaping (ErrorResponseModel) -> Void) {
        networkManager?.arrayResponserequest(request: Router.performFetchVideoType, type: ArrayResponseSource<FetchVideoTypeResponseModel>.self, completionHandler: { result in
            self.getFetchVideoTypeResponseModel = (result as? FetchVideoTypeResponseModelList)!
            responseCallBack()
        },completionErrorHandler: {errorData in
            errorResponseCallBack(errorData)
        }, isShowLoader: false,ignoreErrorCode: 0)
    }
    
    
    func getVideoById(viewer_id: String, video_id: String, sub_video_id: String, responseCallBack: @escaping () -> Void, errorResponseCallBack: @escaping (ErrorResponseModel) -> Void) {
        print("Trigger GetVideoByIdRepository")
        let getVideoByIdRequestModel = GetVideoByIdRequestModel(viewer_id: viewer_id, video_id: video_id, sub_video_id: sub_video_id)
        
        networkManager.request(request: Router.performGetVideoById(getVideoByIdRequestModel), type: ResponseSource<GetVideoByIdResponseModel>.self, completionHandler: {result in
            self.postGetVideoByIdRepsonseModel = (result as? GetVideoByIdResponseModel)
            responseCallBack()
        }, completionErrorHandler: {errorData in errorResponseCallBack(errorData)}, isShowLoader: true,ignoreErrorCode: 0)
    }
    
    
    func videoByCategory(category_id: String, genres: String, type: String, viewer_id:String,pageCount:Int,limit:Int, responseCallBack: @escaping () -> Void, errorResponseCallBack: @escaping (ErrorResponseModel) -> Void) {
        print("Trigger VideoByCategoryRepository")
        let getVideoByCategoryRequestModel = VideoByCategoryRequestModel(category_id: category_id, genres: genres, type: type, viewer_id: viewer_id)
        
        networkManager.arrayResponserequest(request: Router.performVideoByCategory(getVideoByCategoryRequestModel,pageCount,limit), type: ArrayResponseSource<VideoByCategoryResponseModelElement>.self, completionHandler: {result in
            self.postGetVideoByCategoryRepsonseModel = (result as? VideoByCategoryResponseModelList)
            responseCallBack()
        }, completionErrorHandler: {errorData in errorResponseCallBack(errorData)}, isShowLoader: false,ignoreErrorCode: 202)
    }
    
    
    func allCategoryList(genres: String, type: String, viewer_id:String, responseCallBack: @escaping () -> Void, errorResponseCallBack: @escaping (ErrorResponseModel) -> Void) {
        print("Trigger AllCategoryListRepository")
        let getAllCategoryListRequestModel = AllCategoryListRequestModel( genres: genres, type: type, viewer_id: viewer_id)
        
        networkManager.arrayResponserequest(request: Router.performAllCategoryList(getAllCategoryListRequestModel), type: ArrayResponseSource<AllCategoryListResponseModel>.self, completionHandler: {result in
            self.postGetAllCategoryListRepsonseModel = (result as? AllCategoryListResponseModelList)
            responseCallBack()
        }, completionErrorHandler: {errorData in errorResponseCallBack(errorData)}, isShowLoader: false,ignoreErrorCode: 0)
    }
    
    
    func allVideoGenres(responseCallBack: @escaping () -> Void, errorResponseCallBack: @escaping (ErrorResponseModel) -> Void) {
        networkManager?.arrayResponserequest(request: Router.performAllVideoGenres, type: ArrayResponseSource<AllVideoGenresResponseModel>.self, completionHandler: { result in
            self.getAllVideoGenresRepsonseModel = (result as? AllVideoGenresResponseModelList)!
            responseCallBack()
        },completionErrorHandler: {errorData in
            errorResponseCallBack(errorData)
        }, isShowLoader: true,ignoreErrorCode: 0)
    }
    
    func allVideoGenresType(categoryType: String, responseCallBack: @escaping () -> Void, errorResponseCallBack: @escaping (ErrorResponseModel) -> Void) {
        networkManager?.arrayResponserequest(request: Router.performAllVideoGenresTypes(categoryType), type: ArrayResponseSource<AllVideoGenresByTypeResponseModelElement>.self, completionHandler: { result in
            self.getAllVideoGenresByTypeRepsonseModel = (result as? AllVideoGenresByTypeResponseModel)!
            responseCallBack()
        },completionErrorHandler: {errorData in
            errorResponseCallBack(errorData)
        }, isShowLoader: true,ignoreErrorCode: 0)
    }
    
    func addWishList(sub_video_id: String, video_id: String, viewer_id: String, responseCallBack: @escaping () -> Void, errorResponseCallBack: @escaping (ErrorResponseModel) -> Void) {
        print("Trigger Add WishList Repository")
               let addWishListRequestModel = AddWishListRequestModel(sub_video_id: sub_video_id, video_id: video_id, viewer_id: viewer_id)
               
               networkManager.request(request: Router.performAddWishList(addWishListRequestModel), type: ResponseSource<AddWishListResponseModel>.self, completionHandler: {result in
                   self.addWishListResponseModel = (result as? AddWishListResponseModel)
                   responseCallBack()
               }, completionErrorHandler:  {errorData in errorResponseCallBack(errorData)}, isShowLoader: true,ignoreErrorCode: 0)
    }
    
    func removeWishList(wishList_id: String,responseCallBack: @escaping () -> Void, errorResponseCallBack: @escaping (ErrorResponseModel) -> Void) {
        print("Trigger Remove WishList Repository")
                networkManager.request(request: Router.performRemoveWishList(wishList_id), type: ResponseSource<RemoveWishListResponseModel>.self, completionHandler: {result in
                    self.removeWishListResponseModel = (result as? RemoveWishListResponseModel)
                    responseCallBack()
                }, completionErrorHandler:  {errorData in errorResponseCallBack(errorData)}, isShowLoader: true,ignoreErrorCode: 0)
    }
    
    func getSaveVideoWatchDetails(viewer_id : String, video_id: String, sub_video_id : String,device_id:String, responseCallBack: @escaping () -> Void, errorResponseCallBack: @escaping (ErrorResponseModel) -> Void) {
        print("Trigger Get Save Video Watch Details Repository>> \(video_id)")
        let saveVideoWatchDetailsRequestModel = SaveVideoWatchDetailsRequestModel(viewer_id: viewer_id, video_id: video_id, sub_video_id: sub_video_id)
        print("Trigger Get Save Video Watch Details  Repository>> after\(video_id)>>")

                networkManager?.request(request: Router.performSaveVideoWatchDetails(saveVideoWatchDetailsRequestModel), type: ResponseSource<SaveVideoWatchDetailsResponseModel>.self, completionHandler: {result in
                    self.saveVideoWatchDetailsResponseModel = (result as? SaveVideoWatchDetailsResponseModel)
                    responseCallBack()
                }, completionErrorHandler:  {errorData in errorResponseCallBack(errorData)}, isShowLoader: true,ignoreErrorCode: 0)
    }
    
}
