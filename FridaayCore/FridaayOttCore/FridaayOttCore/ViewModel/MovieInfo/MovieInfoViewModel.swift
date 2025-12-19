//
//  MovieInfoViewModel.swift
//  FridaayOttCore
//
//  Created by Uthiramoorthy Manickam on 21/09/23.
//

public class MovieInfoViewModel: BaseViewModel {
    @Inject
    var movieInfoDataSource: MovieInfoDataSource?
    @Inject
    var homeDataSource: HomeDataSource?
    
    @Inject
    var userDefaults: UserDefaultSource
    
    @Published var getSimiliarVideoReponseModel: GetSimiliarVideoResponseModel?
    @Published var addWishListReponseModel: AddWishListResponseModel?
    @Published var removeWishListReponseModel: RemoveWishListResponseModel?
    @Published var likeUnlikeLoveReponseModel: LikeUnlikeLoveResponseModel?
    @Published var saveVideoWatchDetailsReponseModel: SaveVideoWatchDetailsResponseModel?
    
    @Published  var movieInfoVideoByIdResponseModel: MovieInfoGetVideoByIdResponseModel?
    
    @Published  var allBannerResponseModel:AllBannerResponseModelList?
    
    public var category_id: String = ""
    @Published public var info_video_id: String = ""
    @Published public var viewer_id: String = ""
    @Published public var sub_video_id: String = ""
    @Published public var action_type: String = ""
    @Published public var device_id: String = ""
    public var selected_wish_list_id:String = ""
    
    @Published public var isShowLoaderView:Bool = false
    @Published public var isAddRemoveWishFromMovieInfo:Bool = false
    
    
    public override init() {
        super.init()
        viewer_id = Resolver.shared.resolve(UserDefaultSource.self).memberId
        device_id = Resolver.shared.resolve(UserDefaultSource.self).fcmToken
        loaderCallabck = { show in
            self.isShowLoaderView = show
        }
    }
    
    //CALL GET SIMILIAR VIDEO
    public func callGetSimiliar(viewCallBack:@escaping ()->Void,viewErrorCallBack:@escaping (ErrorResponseModel)->Void){
        printLog("Entered callGetSimiliar function>>>")
        loaderCallabck = { show in
            self.isShowLoaderView = show
        }
        movieInfoDataSource?.getSimiliarVideo(category_id: category_id, video_id: info_video_id, viewer_id: viewer_id, responseCallBack: {
            self.getSimiliarVideoReponseModel = self.movieInfoDataSource?.getSimiliarVideoResponseModel()
            print("Get Similiar Video called")
            viewCallBack()
        }, errorResponseCallBack: {errorData in
            viewErrorCallBack(errorData)
        })
    }
    
    //CALL ADD WISHLIST
    public func callAddWishList(viewCallBack:@escaping ()->Void,viewErrorCallBack:@escaping (ErrorResponseModel)->Void){
        movieInfoDataSource?.addWishList(sub_video_id: sub_video_id, video_id: info_video_id, viewer_id: viewer_id, responseCallBack: {
            self.addWishListReponseModel = self.movieInfoDataSource?.postAddWishListResponseModel()
            print("Add WishList called")
            viewCallBack()
        }, errorResponseCallBack: {errorData in
            viewErrorCallBack(errorData)
        })
    }
    
    //REMOVE WISHLIST
    public func callRemoveWishList(viewCallBack:@escaping ()->Void,viewErrorCallBack:@escaping (ErrorResponseModel)->Void){
        movieInfoDataSource?.removeWishList(wishList_id:selected_wish_list_id, responseCallBack:{
            self.removeWishListReponseModel = self.movieInfoDataSource?.deleteRemoveWishListResponseModel()
            print("Remove WishList called")
            viewCallBack()
        }, errorResponseCallBack: {errorData in
            viewErrorCallBack(errorData)
        })
    }
    
    //LIKE UNLIKE LOVE
    public func callLikeUnlikeLove(viewCallBack:@escaping ()->Void,viewErrorCallBack:@escaping (ErrorResponseModel)->Void){
        movieInfoDataSource?.likeUnlikeLove(action_type: action_type,sub_video_id: sub_video_id, video_id: info_video_id, viewer_id: viewer_id, responseCallBack: {
            self.likeUnlikeLoveReponseModel = self.movieInfoDataSource?.likeUnlikeLoveRepsonseModel()
            print("Like Unlike Love called")
            viewCallBack()
        }, errorResponseCallBack: {
            errorData in viewErrorCallBack(errorData)
        })
    }
    
    //GET VIDEO BY ID
    public func callMovieInfoGetVideoById(video_id:String,sub_video_id:String,viewCallBack:@escaping ()->Void,viewErrorCallBack:@escaping (ErrorResponseModel)->Void){
        loaderCallabck = { show in
            self.isShowLoaderView = show
        }
        info_video_id = video_id
        movieInfoDataSource?.getMovieInfoVideoById(viewer_id: viewer_id, video_id: video_id, sub_video_id: sub_video_id, device_id: device_id, responseCallBack: {
            self.movieInfoVideoByIdResponseModel = self.movieInfoDataSource?.getMovieInfoVideoByIdRepsonseModel()
            
            self.isAddRemoveWishFromMovieInfo = self.movieInfoDataSource?.getMovieInfoVideoByIdRepsonseModel().isWishlist ?? false
            print("isAddRemoveWishFromMovieInfo rk >> \(self.movieInfoDataSource?.getMovieInfoVideoByIdRepsonseModel().isWishlist ?? false)")
            if(self.movieInfoDataSource?.getMovieInfoVideoByIdRepsonseModel().wistListId != nil && self.movieInfoDataSource?.getMovieInfoVideoByIdRepsonseModel().wistListId != ""){
                print("Selected Wish id>>> \(self.selected_wish_list_id)")
                self.selected_wish_list_id = self.movieInfoDataSource?.getMovieInfoVideoByIdRepsonseModel().wistListId ?? ""
                
            }
            if(self.movieInfoDataSource?.getMovieInfoVideoByIdRepsonseModel().category != nil && self.movieInfoDataSource?.getMovieInfoVideoByIdRepsonseModel().category != ""){
                self.category_id = self.movieInfoDataSource?.getMovieInfoVideoByIdRepsonseModel().category ?? ""
            }
            viewCallBack()
        }, errorResponseCallBack: {errorData in
            viewErrorCallBack(errorData)
        })
    }
    //SAVE VIDEO WATCH DETAILS
    public func callSaveVideoWatchDetails(viewCallBack:@escaping ()->Void,viewErrorCallBack:@escaping (ErrorResponseModel)->Void){
        movieInfoDataSource?.getSaveVideoWatchDetails(viewer_id: viewer_id, video_id: info_video_id, sub_video_id: sub_video_id, responseCallBack: {
            self.saveVideoWatchDetailsReponseModel = self.movieInfoDataSource?.postSaveVideoWatchDetailsResponseModel()
            print("Save Video Watch Details called")
            viewCallBack()
        }, errorResponseCallBack: {errorData in
            viewErrorCallBack(errorData)
        })
    }
    
//    public func getMovieInfoList(){
//        return self.getSimiliarVideoReponseModel!.
//    }
    
    public func getMovieInfoList()->GetSimiliarVideoResponseModel{
        return self.getSimiliarVideoReponseModel ?? []
    }

    
    public func getMovieInfoTitle(index:Int) -> String
    {
        return self.getSimiliarVideoReponseModel?[index].title ?? ""
    }
    
    public func getMovieInfoDescription(index:Int) -> String
    {
        return self.getSimiliarVideoReponseModel?[index].description ?? ""
    }
    
    public func getMovieInfoThumbnailImage(index:Int) -> String
    {
        return self.getSimiliarVideoReponseModel?[index].thumbnailImage?[0] ?? ""
    }
    
    public func getMainMovieTitle()-> String
    {
        return self.movieInfoVideoByIdResponseModel?.title ?? ""
    }
    
    public func getMainMovieMaturityRating() -> String
    {
        return self.movieInfoVideoByIdResponseModel?.maturityRating ?? ""
    }
    
    public func getMainMovieDescription() ->String
    {
        return self.movieInfoVideoByIdResponseModel?.description ?? ""
    }
    
    public func getMainMovieCast() ->String
    {
        return self.movieInfoVideoByIdResponseModel?.casts ?? ""
    }
    
    public func getMainMovieDirector() ->String
    {
        return self.movieInfoVideoByIdResponseModel?.director ?? ""
    }
    
    public func getMainMovieAudioLanguage() ->String
    {
        return self.movieInfoVideoByIdResponseModel?.audioLanguage ?? ""
    }
    
    public func getMainMovieWishList() -> Bool
    {
        return self.movieInfoVideoByIdResponseModel?.isWishlist ?? false
    }
    
    public func getMainMovieLiked() -> Bool
    {
        return self.movieInfoVideoByIdResponseModel?.like ?? false
    }
    
    public func getMainMovieUnLiked() -> Bool
    {
        return self.movieInfoVideoByIdResponseModel?.unlike ?? false
    }
    
    public func getMainMovieWishLove() -> Bool
    {
        return self.movieInfoVideoByIdResponseModel?.love ?? false
    }
    
    public func getVideoByIndexId(index:Int)->String{
        return self.getSimiliarVideoReponseModel?[index].video?[0].metadataID ?? ""
    }
    
    public func getSubVideoByIndexId(index:Int)->String{
       
        return self.getSimiliarVideoReponseModel?[index].video?[0].id ?? ""
    }
    
    public func getSeasonValue(index:Int)->Int{
       
        return self.getSimiliarVideoReponseModel?[index].season?.count ?? 0
        
    }
    
    public func getmovieInfoReleaseYear()->String{
        return self.movieInfoVideoByIdResponseModel?.releaseDate ?? ""
    }
    
    public func getTabValues()->String{
        return self.movieInfoVideoByIdResponseModel?.videoType ?? ""
    }
    
    public func getSeasonCount()->Int{
        print("show high value \(String(describing: self.movieInfoVideoByIdResponseModel?.season?.count))")
        var getCont : Int = 0
         if(self.movieInfoVideoByIdResponseModel?.season != nil){
             print("show high value 1")
            getCont = self.movieInfoVideoByIdResponseModel?.season?.count ?? 0
        }
        print("show high value 2 \(getCont)")

        return getCont
    }
    
    public func getSeasonNames(index: Int)->String{
        if(index < (self.movieInfoVideoByIdResponseModel?.season?.count ?? 0) ){
            return self.movieInfoVideoByIdResponseModel?.season?[index].title ?? ""
        }else{
            return ""
        }
        
    }
    
    public func getSeasonEpisodeTitles(parentIndex: Int,childIndex:Int)->String{
        return self.movieInfoVideoByIdResponseModel?.season?[parentIndex].video?[childIndex].episodeTitle ?? ""
    }
    
    public func getSeasonEpisodeDescriptions(parentIndex: Int,childIndex:Int)->String{
        return self.movieInfoVideoByIdResponseModel?.season?[parentIndex].video?[childIndex].episodeDescription ?? ""
    }
    
    public func getSeasonEpisodeThumbnailImage(parentIndex: Int,childIndex:Int)->String{
        return self.movieInfoVideoByIdResponseModel?.season?[parentIndex].video?[childIndex].thumbnailImage?[0] ?? ""
    }
    
    public func getSeasonEpisodeDuration(parentIndex: Int,childIndex:Int)->String{
        
            let secToMin = self.movieInfoVideoByIdResponseModel?.season?[parentIndex].video?[childIndex].duration ?? ""
            
            var formattedTime:String {
                guard let seconds = Int(secToMin) else {
                    return "Invalid input"
                }
                let minutes = seconds / 60
                let remainingSeconds = seconds / 60
                
                return String(format: "%dm %02ds", minutes,remainingSeconds)
            }
            return formattedTime
    }
    
    public func getSeaseonVideoCount(index:Int) -> Int {
        return (self.movieInfoVideoByIdResponseModel?.season?[index].video ?? []).count
    }
    
    public func getTrailerThumbnailImage() -> String {
        return self.movieInfoVideoByIdResponseModel?.thumbnailHorizontalImage?[0] ?? ""
    }
    
    public func getMovieInfoTrailer() -> String {
        print("Get Movie Info Trailer called >>>> \(movieInfoVideoByIdResponseModel?.trailer?[0])")
        return self.movieInfoVideoByIdResponseModel?.trailer?[0] ?? ""
    }
    
    public func getSeasonsArray() -> Int{
            if((self.movieInfoVideoByIdResponseModel?.season)?.count == 0 || (self.movieInfoVideoByIdResponseModel?.season) == nil){
                return 0
            }else {
               return (self.movieInfoVideoByIdResponseModel?.season ?? []).count
            }
        }
    
    public func getEpisodeCount(index:Int) -> Int {
        print("values of seassion array count movie info view model \(self.movieInfoVideoByIdResponseModel?.season?.count)  calling index \(index) nof of video  \(self.movieInfoVideoByIdResponseModel?.season?[0].noOfVideo)")
        return index < (self.movieInfoVideoByIdResponseModel?.season?.count ?? 0) ? self.movieInfoVideoByIdResponseModel?.season?[index].noOfVideo ?? 0 : 0
    }
    
    public func getVideoContentType() -> String {
        return self.movieInfoVideoByIdResponseModel?.contentType ?? ""
    }
    
    public func getVideoPlayStatus() -> Bool
    {
        return self.movieInfoVideoByIdResponseModel?.playStatus ?? false
    }
   
    public func getVideoRentPrice() -> String {
        return self.movieInfoVideoByIdResponseModel?.price ?? ""
    }
    
    public func getVideoRentId() -> String {
        return self.movieInfoVideoByIdResponseModel?.id ?? ""
    }
    
    public func getVideoByIdMovieUrl(index: Int) -> String {
        if(self.movieInfoVideoByIdResponseModel?.playStatus == true){
            return self.movieInfoVideoByIdResponseModel?.video?[index].transcodingOutput ?? ""
        }else{
            return ""
        }
    }
    
    public func getVideoByIdStartSkipTime(index: Int) -> TimeInterval {
        if(self.movieInfoVideoByIdResponseModel?.playStatus == true){
            let skipStartTimeText = self.movieInfoVideoByIdResponseModel?.video?[index].skipStartTime ?? ""
            var skipStartTimedouble: Double {
                return Double(skipStartTimeText) ?? 0.0
            }
            return skipStartTimedouble
        }else{
            return 0
        }
    }
    
    public func getVideoByIdEndSkipTime(index: Int) -> TimeInterval {
        if(self.movieInfoVideoByIdResponseModel?.playStatus == true){
            let skipEndTimeText = self.movieInfoVideoByIdResponseModel?.video?[index].skipTime ?? ""
            var skipEndTimeDouble: Double{
                return Double(skipEndTimeText) ?? 0.0
            }
            return skipEndTimeDouble
        }else{
            return 0
        }
    }
    
    public func getMovieDuration(index: Int) -> String {
        if(self.movieInfoVideoByIdResponseModel?.playStatus == true){
            let secToMin = self.movieInfoVideoByIdResponseModel?.video?[index].duration ?? ""
            
            var formattedTime:String {
                guard let seconds = Int(secToMin) else {
                    return "Invalid input"
                }
                let minutes = seconds / 60
                let remainingSeconds = seconds / 60
                
                return String(format: "%dm %02ds", minutes,remainingSeconds)
            }
            return formattedTime
        }else{
            return "04m 20s"
        }
    }
    
    public func getMovieReleasedYear() -> String {
        let fullDateFormat = self.movieInfoVideoByIdResponseModel?.releaseDate ?? ""
        
        var formattedYear: String {
               let dateFormatter = DateFormatter()
               dateFormatter.dateFormat = "yyyy-MM-dd"
               
               if let date = dateFormatter.date(from: fullDateFormat) {
                   let calendar = Calendar.current
                   let year = calendar.component(.year, from: date)
                   return String(year)
               } else {
//                   return "Invalid date format"
                   ///Testing Purpose return is changed...!
                   return "2024"
               }
           }
        return formattedYear
    }
    
    public func getNextEpisodeStartDuration(seasonIndex: Int,episodeIndex: Int) -> String {
        return self.movieInfoVideoByIdResponseModel?.season?[seasonIndex].video?[episodeIndex].nextEpisodeStartTime ?? ""
    }
    
    public func getNextEpisodeEndDuration(seasonIndex: Int,episodeIndex: Int) -> String {
        return self.movieInfoVideoByIdResponseModel?.season?[seasonIndex].video?[episodeIndex].nextEpisodeEndTime ?? ""
    }
    
    public func getVideoByIdStartSkipTimeForSeason(index: Int,childIndex: Int) -> TimeInterval {
        let skipStartTimeTextForSeason = self.movieInfoVideoByIdResponseModel?.season?[index].video?[childIndex].skipStartTime ?? ""
        var skipStartTimedoubleForSeason: Double {
                return Double(skipStartTimeTextForSeason) ?? 0.0
            }
        return skipStartTimedoubleForSeason
    }
    
    public func getVideoByIdEndSkipTimeForSeason(index: Int,childIndex: Int) -> TimeInterval {
        let skipEndTimeTextForSeason = self.movieInfoVideoByIdResponseModel?.season?[index].video?[childIndex].skipTime ?? ""
        var skipEndTimedoubleForSeason: Double {
                return Double(skipEndTimeTextForSeason) ?? 0.0
            }
        return skipEndTimedoubleForSeason
    }
    
    public func getNextEpisodeStartTimeForSeason(seasonIndex: Int,episodeIndex: Int) -> TimeInterval {
        
        let nextEpisodeStartTimeTextForSeason = self.movieInfoVideoByIdResponseModel?.season?[seasonIndex].video?[episodeIndex].nextEpisodeStartTime ?? ""
        var nextEpisodeStartTimedoubleForSeason: Double {
                return Double(nextEpisodeStartTimeTextForSeason) ?? 0.0
            }
        return nextEpisodeStartTimedoubleForSeason
        
    }
    
    public func getNextEpisodeEndTimeForSeason(seasonIndex: Int,episodeIndex: Int) -> TimeInterval {
        
        let nextEpisodeEndTimeTextForSeason = self.movieInfoVideoByIdResponseModel?.season?[seasonIndex].video?[episodeIndex].nextEpisodeEndTime ?? ""
        var nextEpisodeEndTimedoubleForSeason: Double {
                return Double(nextEpisodeEndTimeTextForSeason) ?? 0.0
            }
        return nextEpisodeEndTimedoubleForSeason
        
    }
    
    public func getSeasonEpisodeUrl(seassion:Int,episodeIndex:Int) -> String {
        return self.movieInfoVideoByIdResponseModel?.season?[seassion].video?[episodeIndex].transcodingOutput ?? ""
    }
    
    public func getMainMovieGenre() -> String
    {
        return self.movieInfoVideoByIdResponseModel?.genres ?? ""
    }
    
    public func getVideoByIdWatchTime() -> TimeInterval {
        if(self.movieInfoVideoByIdResponseModel?.playStatus == true){
            let watchTimeSeconds = self.movieInfoVideoByIdResponseModel?.watchTime ?? 0.0
            var watchTimeMilliSeconds: Double {
                return Double(watchTimeSeconds)
            }
            return watchTimeMilliSeconds
        }else{
            return 0
        }
    }
    
    public func getMainMovieVideoId() -> String
    {
        printLog("Main Movie Video Id -> \(self.movieInfoVideoByIdResponseModel?.video?[0].metadataID ?? "")")
        return self.movieInfoVideoByIdResponseModel?.video?[0].metadataID ?? ""
    }
    
    public func getMainMovieSubVideoId() -> String
    {
        printLog("Main Movie Sub Video Id -> \(self.movieInfoVideoByIdResponseModel?.video?[0].id ?? "")")
        return self.movieInfoVideoByIdResponseModel?.video?[0].id ?? ""
    }
    
    public func getInfoMovieTitle() -> String {
        return self.movieInfoVideoByIdResponseModel?.title ?? ""
    }
    
//    public func getInfoThumbnailImage() -> [String] {
//        return self.movieInfoVideoByIdResponseModel?.thumbnailImage?[0] ?? []
//    }
    
    public func getMultiLanguage() -> Bool
    {
        return self.movieInfoVideoByIdResponseModel?.multiLanguage ?? false
    }
    
}
 
