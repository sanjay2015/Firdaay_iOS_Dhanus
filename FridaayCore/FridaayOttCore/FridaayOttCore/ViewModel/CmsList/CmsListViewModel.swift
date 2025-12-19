//
//  CmsListViewModel.swift
//  FridaayOttCore
//
//  Created by Inovatrik on 05/03/24.
//

public class CmsListViewModel: BaseViewModel{
    @Inject
    var cmsListDataSource: CmsListDataSource?
    
    @Published  var cmsListReponseModel: CMSListResponseModel?
    
    
    public var isShowLoaderView:Bool = false
    
    public override init() {
        super.init()
        loaderCallabck = { show in
            self.isShowLoaderView = show
        }
    }
    
    // CALL CMS LIST API
    
    public func callCmsList(viewCallBack:@escaping ()->Void,viewErrorCallBack:@escaping (ErrorResponseModel)->Void){
        printLog("Entered CMS List >>>>")
        cmsListDataSource?.fetchCmsList(responseCallBack: {
            self.cmsListReponseModel = self.cmsListDataSource?.cmsListResponseModel()
            print("CMS List called")
            viewCallBack()
        }, errorResponseCallBack: {errorData in
            viewErrorCallBack(errorData)
        })
    }
    
    //CMS LIST COUNT
    public func getCmsListCount() -> Int{
        return cmsListReponseModel?.count ?? 0
    }
    
    //CMS LIST TITLES
    public func getCmsListTitles(index: Int) -> String{
        return cmsListReponseModel?[index].title ?? ""
    }
    
    //CMS LIST PAGE URL'S
    public func getCmsListUrls(index: Int) -> String{
        printLog(" test Image urls pageURL  \(cmsListReponseModel?[index].pageURL ?? "")")

        return cmsListReponseModel?[index].pageURL ?? ""
    }
    
    //CMS LIST ICON URL'S
    public func getCmsListIconUrls(index: Int) -> String{
        printLog(" test Image urls  \(cmsListReponseModel?[index].iconURL ?? "")")
        return cmsListReponseModel?[index].iconURL ?? ""
    }
}
