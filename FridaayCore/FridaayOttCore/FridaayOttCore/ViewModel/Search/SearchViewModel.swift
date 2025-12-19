//
//  SearchViewModel.swift
//  FridaayOttCore
//
//  Created by Uthiramoorthy Manickam on 20/09/23.
//

public class SearchViewModel: BaseViewModel {
    
    @Inject
    var searchDataSource: SearchDataSource?
    
    @Inject
    var userDefaults: UserDefaultSource
    
    @Published  var searchTitleResponseModel:SearchTitleResponseModel?
    @Published  var getSearchVideo:SearchVideo?
    
    
    @Published  public  var isShowLoaderView:Bool = false
    
    //Search Title Params:-
    
    @Published public var genres:String = ""
    @Published public var language:String = ""
    @Published public var preference:String = ""
    @Published public var search:String = ""
    @Published public var sort_by:String = ""
    @Published public var title:String = ""
    @Published public var viewer_id:String = ""
    @Published public var loadMore: Bool = true
    public override init() {
        super.init()
        viewer_id = Resolver.shared.resolve(UserDefaultSource.self).memberId
                print("get memberId id new >>>> \(Resolver.shared.resolve(UserDefaultSource.self).memberId)")
        loaderCallabck = { show in
            self.isShowLoaderView = true
        }
    }
    
    public func callSearchTitle(viewCallBack:@escaping ()->Void,viewErrorCallBack:@escaping (ErrorResponseModel)->Void,appendData:Bool = false ){
        searchDataSource?.searchTitle(genres: genres, language: language, preference: preference, search: search, sort_by: sort_by, title: title, viewer_id: viewer_id,pageCount: getSearchListPageCount(),limit: 10, responseCallBack: {
            print("Search Title called")
            if(!appendData){
                self.searchTitleResponseModel = self.searchDataSource?.searchTitleResponseModel()

            }else{
                if((self.searchDataSource?.searchTitleResponseModel().searchVideo ?? []).count == 0){
                    self.searchTitleResponseModel!.loadMore = false
                }else{
                    self.loadMore = false
                }
            }
            viewCallBack()
        }, errorResponseCallBack: {
            errorData in
            viewErrorCallBack(errorData)
        })
    }
    
    public func getSearchTitleResponse()->[SearchVideo]
    {
        return (self.searchTitleResponseModel?.searchVideo!) ?? []
    }
    
    public func getSearchListTitle(index:Int)->String
    {
        printLog("Values of Titles >>> \(self.searchTitleResponseModel?.searchVideo?[index].title ?? "")")
        return (self.searchTitleResponseModel?.searchVideo?[index].title) ?? ""
    }
    
    public func getSearchTitleThumbnailImage(index:Int)->String
    {
//        printLog("\(index) >>> Values of thumbnailImage >>> \(self.searchTitleResponseModel?.searchVideo?[index].thumbnailImage?[0] ?? "")")
        return (self.searchTitleResponseModel?.searchVideo?[index].thumbnailImage?[0]) ?? ""
    }
    
    public func getVideoByIndexId(index:Int)->String{
        return self.searchTitleResponseModel?.searchVideo?[index].video?[0].metadataID ?? ""
    }
    
    public func getSubVideoByIndexId(index:Int)->String{
       
        return self.searchTitleResponseModel?.searchVideo?[index].video?[0].id ?? ""
    }
    
    public func getSearchListPageCount() -> Int
    {
        return self.searchTitleResponseModel?.pageCount ?? 0
    }
    
    public func getSearchListVideoCount() -> Int
    {
        return self.searchTitleResponseModel?.searchVideo?.count ?? 0
    }
    
//    public func getSearchVideoListPageLoadMoreStatus()->Bool
//    {
//        return  self.searchTitleResponseModel?.loadMore ?? true
//    }
    
    public func updateSearchPageCount(){
        printLog("Entered updateSearchPageCount >>> \(loadMore)")
        if(loadMore){
            printLog("Entered if condition>>>")
            self.searchTitleResponseModel?.pageCount =  (self.searchTitleResponseModel?.pageCount ?? 0)+1
            self.callSearchTitle( viewCallBack: {}, viewErrorCallBack: {error in },appendData: true)
        }
    }
    
    public func getSearchListDescription(index:Int)->String
    {
        printLog("Values of Description >>> \(self.searchTitleResponseModel?.searchVideo?[index].description ?? "")")
        return (self.searchTitleResponseModel?.searchVideo?[index].description) ?? ""
    }
    
    public func getSearchTitleList(index:Int) -> String {
        return self.searchTitleResponseModel?.titleRelated?[index] ?? ""
    }
    
    public func getSearchTitleListCount() -> Int {
        return self.searchTitleResponseModel?.titleRelated?.count ?? 0
    }
}



