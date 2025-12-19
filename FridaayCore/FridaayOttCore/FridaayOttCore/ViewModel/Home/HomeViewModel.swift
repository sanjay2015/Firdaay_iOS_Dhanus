//
//  AllBannerVideoViewModel.swift
//  FridaayOttCore
//
//  Created by Uthiramoorthy Manickam on 19/09/23.
//

import SwiftUI
import StoreKit

public class HomeViewModel: BaseViewModel{
    
    @Inject
    var homeDataSource: HomeDataSource?
    
    @Inject
    var userDefaults: UserDefaultSource
    @Published  var fetchVideoTypeResponseModel:FetchVideoTypeResponseModelList?
    @Published  var allVideoGenresResponseModel:AllVideoGenresResponseModelList?
    @Published  var allBannerResponseModel:AllBannerResponseModelList?
    @Published  var videoByIdResponseModel:GetVideoByIdResponseModel?
    @Published  var allCategoryListResponseModel:AllCategoryListResponseModelList?
    @Published  var addWishListReponseModel: AddWishListResponseModel?
    @Published  var removeWishListReponseModel: RemoveWishListResponseModel?
    @Published  var allVideoGenresByTypeResponseModel:AllVideoGenresByTypeResponseModel?
    @Published  var getVideoByCategoryResponseModel:VideoByCategoryResponseModelList?
    @Published var saveVideoWatchDetailsReponseModel: SaveVideoWatchDetailsResponseModel?
    //All Banner Video Parameters:-
    
    @Published public var viewer_id:String = ""
    @Published public var type:String = ""
    @Published public var genres:String = ""
    @Published public var selectedType:String = ""
    
    //Get Video by Id paramteres:-
    
    @Published public var video_id:String = ""
    @Published public var sub_video_id:String = ""
    @Published public var device_id:String = ""
    
    
    //Video By Category params:-
    @Published public var category_id:String = ""
    public var selected_wish_list_id:String = ""
    @Published public var wishlist_status:Bool = false
    
    @Published public var isShowLoaderView:Bool = false
    @Published public var isAddRemoveWish:Bool = false
    
    public static var currentBannerPos:Int = -1
    public  var categoryPosition:Int = 0
    
    @Published public var selectedGenreType = LocalizedStringKey("action_home")
    @Published public var selectedCategoryType = LocalizedStringKey("action_categories")
    
    public override init() {
        super.init()
        viewer_id = Resolver.shared.resolve(UserDefaultSource.self).memberId
        device_id = Resolver.shared.resolve(UserDefaultSource.self).fcmToken
        loaderCallabck = { show in
            self.isShowLoaderView = show
        }
    }
    
    //**** API Section Start ****//
    
    // This API used for getting Banner Section Param Values
    public func callAllBannerVideo(viewCallBack:@escaping ()->Void,viewErrorCallBack:@escaping (ErrorResponseModel)->Void){
        loaderCallabck = { show in
            self.isShowLoaderView = show
        }
        homeDataSource?.allBannerVideo(viewer_id: viewer_id, type: type, genres: genres,device_id: device_id, responseCallBack: {
            self.allBannerResponseModel = self.homeDataSource?.allBannerVideoRepsonseModel()
            print("All Banner Video called")
            viewCallBack()
        }, errorResponseCallBack: {errorData in
            viewErrorCallBack(errorData)
        })
    }
    
    // This API used for showing Banner Image
    public func callGetVideoById(position:Int,viewCallBack:@escaping ()->Void,viewErrorCallBack:@escaping (ErrorResponseModel)->Void){
        video_id = self.getVideoId(index:position)
        sub_video_id = self.getSubVideoId(index:position)
        homeDataSource?.getVideoById(viewer_id: viewer_id, video_id: self.getVideoId(index:position), sub_video_id: self.getSubVideoId(index:position), responseCallBack: {
            self.videoByIdResponseModel = self.homeDataSource?.getVideoByIdRepsonseModel()
            
            self.isAddRemoveWish = self.homeDataSource?.getVideoByIdRepsonseModel().isWishlist ?? false
            print("isAddRemoveWish rk >> \(self.homeDataSource?.getVideoByIdRepsonseModel().wistListId ?? "")")
            if(self.homeDataSource?.getVideoByIdRepsonseModel().wistListId != nil && self.homeDataSource?.getVideoByIdRepsonseModel().wistListId != ""){
                self.selected_wish_list_id = self.homeDataSource?.getVideoByIdRepsonseModel().wistListId ?? ""
            }
            viewCallBack()
        }, errorResponseCallBack: {errorData in
            viewErrorCallBack(errorData)
        })
    }
    // This API used for shows the bottom listView Images
    public func callGetVideoByCategory(position:Int,viewCallBack:@escaping ()->Void,viewErrorCallBack:@escaping (ErrorResponseModel)->Void,appendData:Bool = false  ){
        loaderCallabck = { show in
            self.isShowLoaderView = show
        }
        homeDataSource?.videoByCategory(category_id: self.allCategoryListResponseModel?[position].id ?? "", genres: genres, type: type, viewer_id: viewer_id,pageCount: getVideoListPageCount(position: position),limit: 10, responseCallBack: {
            if(!appendData){
            self.allCategoryListResponseModel![position].videoByCategoryResponseModelList = self.homeDataSource?.videoByCategoryResponseModel()
                
            } else {
                if((self.homeDataSource?.videoByCategoryResponseModel() ?? []).count == 0)
                {
                    self.allCategoryListResponseModel![position].loadMore = false
                }
                self.allCategoryListResponseModel![position].videoByCategoryResponseModelList?.append(contentsOf: self.homeDataSource?.videoByCategoryResponseModel() ?? [])
              
            }
            viewCallBack()
            
        }, errorResponseCallBack: {errorData in
            viewErrorCallBack(errorData)
        })
    }
    
    // This API used for shows the bottom listView Title
    public func callHorizontalCategoryListTitleAPI(viewCallBack:@escaping ()->Void,viewErrorCallBack:@escaping (ErrorResponseModel)->Void){
        homeDataSource?.allCategoryList(genres: genres, type: type, viewer_id: viewer_id, responseCallBack: {
            self.allCategoryListResponseModel = self.homeDataSource?.allCategoryListResponseModel()
            viewCallBack()
            self.callVideosListByCategory()
        }, errorResponseCallBack: {errorData in
            viewErrorCallBack(errorData)
        })
    }
    
    // This API used for show Main Category List
    public func callFetchVideo(viewCallBack:@escaping ()->Void,viewErrorCallBack:@escaping (ErrorResponseModel)->Void){
        homeDataSource?.fetchVideoType(responseCallBack:{
            self.fetchVideoTypeResponseModel = self.homeDataSource?.fetchVideoTypeRepsonseModel()
            viewCallBack()
        },errorResponseCallBack: {errorData in
            viewErrorCallBack(errorData)
        })
        
    }
    
    // This API used for show Sub Category List
    public func callAllVideoGenres(viewCallBack:@escaping ()->Void,viewErrorCallBack:@escaping (ErrorResponseModel)->Void){
        homeDataSource?.allVideoGenres(responseCallBack: {
            print("All Video Genres called")
            self.allVideoGenresResponseModel = self.homeDataSource?.allVideoGenresResponseModel()
            viewCallBack()
        }, errorResponseCallBack: {errorData in
            viewErrorCallBack(errorData)
        })
    }
    // This API used for show Sub Category List With Type
    public func callAllVideoGenresWithType(viewCallBack:@escaping ()->Void,viewErrorCallBack:@escaping (ErrorResponseModel)->Void){
        homeDataSource?.allVideoGenresType(categoryType: selectedType,responseCallBack: {
            print("All Video Genres called")
            self.allVideoGenresByTypeResponseModel = self.homeDataSource?.allVideoGenresByTypeResponseModel()
            viewCallBack()
        }, errorResponseCallBack: {errorData in
            viewErrorCallBack(errorData)
        })
    }
    
    
    //CALL ADD WISHLIST
    public func callAddWishList(viewCallBack:@escaping ()->Void,viewErrorCallBack:@escaping (ErrorResponseModel)->Void){
        homeDataSource?.addWishList(sub_video_id: sub_video_id, video_id: video_id, viewer_id: viewer_id, responseCallBack: {
            self.addWishListReponseModel = self.homeDataSource?.postAddWishListResponseModel()
            if(self.addWishListReponseModel?.id != nil && self.addWishListReponseModel?.id != ""){
                self.selected_wish_list_id = self.addWishListReponseModel?.id  ?? ""
            }
            
        }, errorResponseCallBack: {errorData in
            viewErrorCallBack(errorData)
        })
    }
    
    //REMOVE WISHLIST
    public func callRemoveWishList(viewCallBack:@escaping ()->Void,viewErrorCallBack:@escaping (ErrorResponseModel)->Void){
        printLog("Saved id >> \(selected_wish_list_id)")
        
        homeDataSource?.removeWishList(wishList_id:selected_wish_list_id, responseCallBack:{
            self.removeWishListReponseModel = self.homeDataSource?.deleteRemoveWishListResponseModel()
            print("Remove WishList called")
            viewCallBack()
        }, errorResponseCallBack: {errorData in
            viewErrorCallBack(errorData)
        })
    }
    
    //SAVE VIDEO WATCH DETAILS
    public func callSaveVideoWatchDetails(viewCallBack:@escaping ()->Void,viewErrorCallBack:@escaping (ErrorResponseModel)->Void){
        homeDataSource?.getSaveVideoWatchDetails(viewer_id: viewer_id, video_id: video_id, sub_video_id: sub_video_id,device_id: device_id, responseCallBack: {
            self.saveVideoWatchDetailsReponseModel = self.homeDataSource?.postSaveVideoWatchDetailsResponseModel()
            print("Save Video Watch Details called")
            viewCallBack()
        }, errorResponseCallBack: {errorData in
            viewErrorCallBack(errorData)
        })
    }
    
    public func updateCurrentBannerPosition()
    {
        HomeViewModel.currentBannerPos = HomeViewModel.currentBannerPos+1
    }
    
    public func getCategoryNames()->[String]
    {
        return self.allCategoryListResponseModel?.map{$0.title!} ?? []
    }
    public func getCategoryNamesByIndex(index:Int)->String
    {
        return self.getCategoryNames().count > index ? self.getCategoryNames()[index] : ""
    }
    public func getVideoListByCategory(position:Int)->VideoByCategoryResponseModelList
    {
        return  self.allCategoryListResponseModel?[position].videoByCategoryResponseModelList ?? []
    }
    public func getVideoListPageCount(position:Int)->Int
    {
        return  self.allCategoryListResponseModel?[position].pageCount ?? 0
    }
    public func getVideoListPageLoadMoreStatus(position:Int)->Bool
    {
        return  self.allCategoryListResponseModel?[position].loadMore ?? true
    }
    public func getCategoryByVideoListCount(position:Int)->Int
    {
        return  self.allCategoryListResponseModel?[position].videoByCategoryResponseModelList?.count ?? 0
    }
    public func getCategoryId(index:Int)->String{
        return self.allCategoryListResponseModel?[index].id ?? ""
    }
    
    public func getVideoByIndex(parentIndex:Int,index:Int)->String{
        return self.allCategoryListResponseModel?[parentIndex].videoByCategoryResponseModelList?[index].thumbnailImage?[0] ?? ""
    }
    public func getVideosListByIndex(parentIndex:Int)->[String]{
        if((self.allCategoryListResponseModel?.count ?? 0) > 0)
        {
            return self.allCategoryListResponseModel?[parentIndex].videoByCategoryResponseModelList?.map{$0.thumbnailImage?[0] ?? "" } ?? []
        }else {
            return []
        }
    }
    public func callCategoryByFilter(index:Int){
        self.allCategoryListResponseModel = []
        let itemCount = (getVideoTypeResponseItem().count )
        if(index != 0 &&  (itemCount - 1) != index  )
        {
            type = getVideoTypeResponseItemTitle(index: index)
        }else{
            type = ""
        }
        callHorizontalCategoryListTitleAPI(viewCallBack:{},viewErrorCallBack:{errorData in})
        
    }
    
    public func callVideosListByCategory()
    {
        let categoryCount = self.allCategoryListResponseModel?.count ?? 0
        if(self.categoryPosition < categoryCount)
        {
            self.callGetVideoByCategory(position:self.categoryPosition,viewCallBack: {
                self.callVideosListByCategory()
            }, viewErrorCallBack: { error in })
            self.categoryPosition = self.categoryPosition + 1
        }else{
            self.categoryPosition = 0
        }
        
    }
    public func getVideoTypeResponseItemTitle(index:Int)->String
    {
        var titleListArr:[String] = []
        titleListArr.append("Home")
        titleListArr.append(contentsOf: fetchVideoTypeResponseModel?.map{$0.title!} ?? [])
        titleListArr.append("My List")
        titleListArr.append("Logout")
        return titleListArr[index]
    }
    
    public func getVideoTypeResponseItem()->[String]
    {
        var titleListArr:[String] = []
        titleListArr.append("Home")
        titleListArr.append(contentsOf: fetchVideoTypeResponseModel?.map{$0.title!} ?? [])
        titleListArr.append("My List")
        titleListArr.append("Logout")
        return titleListArr
    }
    
    
    public func getAllVideoGenresResponse()->AllVideoGenresResponseModelList{
        return self.allVideoGenresResponseModel ?? []
    }
    
    public func getAllVideoGenresByTypeResponse()->AllVideoGenresByTypeResponseModel{
        return self.allVideoGenresByTypeResponseModel ?? []
    }
    
    public func getAllVideoGenresTitleList(index:Int)-> String{
        return self.allVideoGenresResponseModel![index].title ?? ""
    }
    
    public func getAllVideoGenresTitleListByType(index:Int)-> String{
        return self.allVideoGenresByTypeResponseModel![index].title ?? ""
    }
    
    public func getAllBannerReponseModelCount()->Int
    {
        return  self.allBannerResponseModel?.count ?? 0
    }
    
    public func getVideoId(index:Int)->String
    {
        return  self.allBannerResponseModel![index].bannerVideo?[0].metadataID ?? ""
    }
    
    public func getSubVideoId(index:Int)->String
    {
        return  self.allBannerResponseModel![index].bannerVideo?[0].id ?? ""
    }
    
    public func getBannerImage(index:Int)->String
    {
        return self.allBannerResponseModel?[index].thumbnailImage?[0] ?? ""
    }
    
    public func getGenresName()->String
    {
        return self.videoByIdResponseModel?.genres ?? ""
    }
    
    public func getSelectedWishListId()->String
    {
        return  self.homeDataSource?.postAddWishListResponseModel().id ?? ""
    }
    
    public func updateSelectedType(index:Int) -> LocalizedStringKey
    {
        selectedGenreType = LocalizedStringKey(self.getVideoTypeResponseItemTitle(index: index))
        return selectedGenreType
    }
    
    public func updateSelectedCategoryType(index:Int) -> LocalizedStringKey
    {
        selectedCategoryType = LocalizedStringKey(self.allVideoGenresResponseModel![index].title ?? "")
        return selectedCategoryType
    }
    
    public func updateSelectedCategory(index:Int) -> LocalizedStringKey
    {
        selectedCategoryType = LocalizedStringKey(self.allVideoGenresByTypeResponseModel![index].title ?? "")
        return selectedCategoryType
    }
    
    public func updatePageCount(position:Int)
    {
        printLog(" values of loadmore status \(getVideoListPageLoadMoreStatus(position: position))")
        if(getVideoListPageLoadMoreStatus(position: position)){
        self.allCategoryListResponseModel?[position].pageCount =  (self.allCategoryListResponseModel?[position].pageCount ?? 0)+1
        
        self.callGetVideoByCategory(position:position,viewCallBack: {
          
        }, viewErrorCallBack: { error in },appendData: true)
            
        }
    }
    
    public func getVideoByIndexId(parentIndex:Int,index:Int)->String{
           return self.allCategoryListResponseModel?[parentIndex].videoByCategoryResponseModelList?[index].video?[0].metadataID ?? ""
       }

   public func getSubVideoByIndexId(parentIndex:Int,index:Int)->String{

           return self.allCategoryListResponseModel?[parentIndex].videoByCategoryResponseModelList?[index].video?[0].id ?? ""
       }
    
    public func getCategoriesId(index: Int) -> String {
        return self.allVideoGenresByTypeResponseModel?[index].id ?? ""
    }
    
    public func getMovieUrl(index:Int) -> String {
        print("  test Video Url data \(self.allBannerResponseModel?[index].bannerVideo?[0].transcodingOutput ?? "")")
        return self.allBannerResponseModel?[index].bannerVideo?[0].transcodingOutput ?? ""
    }
    
    public func getMovieStartSkipTime(index:Int) -> TimeInterval {
        
        let movieSkipStartTimeText = self.allBannerResponseModel?[index].bannerVideo?[0].skipStartTime ?? ""
        var movieSkipStartTimedouble: Double {
                return Double(movieSkipStartTimeText) ?? 0.0
            }
        return movieSkipStartTimedouble
        
    }
    
    public func getMovieEndSkipTime(index:Int) -> TimeInterval {
        
        let movieSkipEndTimeText = self.allBannerResponseModel?[index].bannerVideo?[0].skipTime ?? ""
        var movieSkipEndTimedouble: Double {
                return Double(movieSkipEndTimeText) ?? 0.0
            }
        return movieSkipEndTimedouble
    }
    
    public func getMoviePlayStatus(index:Int) -> Bool{
        print("Play status upcate \(self.allBannerResponseModel?[index].playStatus ?? false)")
        return self.allBannerResponseModel?[index].playStatus ?? false
    }
    
    public func getVideoContentType(index:Int) -> String{
        return self.allBannerResponseModel?[index].contentType ?? ""
    }
    
    public func getBannerVideoId(index:Int) -> String{
        return self.allBannerResponseModel?[index].id ?? ""
    }
    
    public func getBannerVideoWatchTime(index:Int) -> TimeInterval {
        if(self.allBannerResponseModel?[index].playStatus == true){
            let watchTimeSeconds = self.allBannerResponseModel?[index].watchTime ?? 0
            var watchTimeMilliSeconds: Double {
                return Double(watchTimeSeconds)
            }
            return watchTimeMilliSeconds
        }else{
            return 0
        }
    }
    
    public func getBannerVideoId(index: Int,sub_index: Int) -> String
    {
        return self.allBannerResponseModel?[index].bannerVideo?[0].metadataID ?? ""
    }
    
    public func getBannerSubVideoId(index: Int,sub_index: Int) -> String
    {
        return self.allBannerResponseModel?[index].bannerVideo?[0].id ?? ""
    }
    
    public func getBannerNextEpisodeStartTime(index:Int) -> TimeInterval {
        
        let seriesNextEpisodeStartTimeText = self.allBannerResponseModel?[index].bannerVideo?[0].nextEpisodeStartTime ?? ""
        var seriesNextEpisodeStartTimedouble: Double {
                return Double(seriesNextEpisodeStartTimeText) ?? 0.0
            }
        return seriesNextEpisodeStartTimedouble
        
    }
    
    public func getBannerNextEpisodeEndTime(index:Int) -> TimeInterval {
        
        let seriesNextEpisodeEndTimeText = self.allBannerResponseModel?[index].bannerVideo?[0].nextEpisodeEndTime ?? ""
        var seriesNextEpisodeEndTimedouble: Double {
                return Double(seriesNextEpisodeEndTimeText) ?? 0.0
            }
        return seriesNextEpisodeEndTimedouble
    }
    
    public func getNextEpisodeUrl(index: Int,seasonIndex: Int, episodeIndex: Int) -> String{
        return self.allBannerResponseModel?[index].season?[seasonIndex].video?[episodeIndex].transcodingOutput ?? ""
    }
    
    public func getBannerSeasonArrayCount(index: Int,seasonIndex: Int) -> Int{
        return index < (self.allBannerResponseModel?[index].season?.count ?? 0) ? self.allBannerResponseModel?[index].season?[seasonIndex].noOfVideo ?? 0 : 0
    }
    
    public func getSeasonCount(index: Int) -> Int {
        printLog("Get Season Count called >>>> \(self.allBannerResponseModel?[index].season?.count ?? 0)")
        return self.allBannerResponseModel?[index].season?.count ?? 0
    }
    
    public func getEpisodeCount(index: Int,seasonIndex: Int) -> Int {
        printLog("Get Season Count called >>>> \(self.allBannerResponseModel?[index].season?[seasonIndex].video?.count ?? 0)")
        return self.allBannerResponseModel?[index].season?[seasonIndex].video?.count ?? 0
    }
    
    public func getBannerImageForiPad(index:Int)->String
    {
        return self.allBannerResponseModel?[index].thumbnailHorizontalImage?[0] ?? ""
    }
    
    public func getCategoryNamesId(index:Int)-> String
    {
        return self.allCategoryListResponseModel?[index].id ?? ""
    }
    
    public func getCategoryWatchProgress(index:Int,childIndex: Int) -> Double{
        
//        if(self.movieInfoVideoByIdResponseModel?.playStatus == true){
//            let skipStartTimeText = self.movieInfoVideoByIdResponseModel?.video?[index].skipStartTime ?? ""
//            var skipStartTimedouble: Double {
//                return Double(skipStartTimeText) ?? 0.0
//            }
//            return skipStartTimedouble
//        }else{
//            return 0
//        }
        
        let watchProgressString = self.allCategoryListResponseModel?[index].videoByCategoryResponseModelList?[childIndex].watchProgress ?? ""
        var watchProgressDouble: Double{
            printLog("String Watch progress -> \(self.allCategoryListResponseModel?[index].videoByCategoryResponseModelList?[childIndex].watchProgress ?? "")")
            return Double(watchProgressString) ?? 0.0
        }
        printLog("Double Watch progress -> \(watchProgressDouble)")
        return watchProgressDouble
    }
    
    public func getMovieName(index: Int) -> String {
        return self.allBannerResponseModel?[index].title ?? ""
    }
        
    public func getMaturityRatings(index: Int) -> String {
        return self.allBannerResponseModel?[index].rating ?? ""
    }
    
    public func getMovieDescription(index: Int) -> String {
        return self.allBannerResponseModel?[index].description ?? ""
    }
    
    public func getMovieBannerImage(index: Int) -> String {
        return self.allBannerResponseModel?[index].bannerImage?[0] ?? ""
    }
}

