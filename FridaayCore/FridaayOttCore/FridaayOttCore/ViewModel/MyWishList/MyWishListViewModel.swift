//
//  MyWishListViewModel.swift
//  FridaayOttCore
//
//  Created by Uthiramoorthy Manickam on 21/09/23.
//

import Foundation

public class MyWishListViewModel: BaseViewModel {
    @Inject
    var myWishListDataSource: MyWishListDataSource?
    
    @Inject
    var userDefaults: UserDefaultSource
    
    @Published var myWishListResponseModel: FetchListResponseModel?
    
    var myWishListViewerId:String = ""
    
    
    @Published public var isShowLoaderView:Bool = false
    
    
    public override init() {
        super.init()
        myWishListViewerId = Resolver.shared.resolve(UserDefaultSource.self).memberId
        loaderCallabck = { show in
            self.isShowLoaderView = show
        }
    }
    
   public func callMyWishList(viewCallBack:@escaping ()->Void,viewErrorCallBack:@escaping (ErrorResponseModel)->Void){
       myWishListDataSource?.myWishList(myWishListViewerId:myWishListViewerId,responseCallBack: {
            self.myWishListResponseModel = self.myWishListDataSource?.myWishListReponseModel()
            print("My WishList called")
            viewCallBack()
        }, errorResponseCallBack: {
            errorData in viewErrorCallBack(errorData)
        })
    }
    
    public func getMyWishListCount()->FetchListResponseModel{
        return self.myWishListResponseModel ?? []
    }
    
    public func getMyWishListMovieImage(index: Int) -> String
    {
        return self.myWishListResponseModel?[index].videoID?.thumbnailImage?[0] ?? ""
    }
    
    public func getMyWishListMovieName(index: Int) -> String
    {
        return self.myWishListResponseModel?[index].videoID?.title ?? ""
    }
    
    
    public func getVideoByIndexId(index:Int)->String{
        return self.myWishListResponseModel?[index].videoID?.video?[0].metadataID ?? ""
    }
    
    public func getSubVideoByIndexId(index:Int)->String{
       
        return self.myWishListResponseModel?[index].subVideoID ?? ""
    }
    
    public func getMyWishListMovieDescription(index: Int) -> String
    {
        return self.myWishListResponseModel?[index].videoID?.description ?? ""
    }
}
