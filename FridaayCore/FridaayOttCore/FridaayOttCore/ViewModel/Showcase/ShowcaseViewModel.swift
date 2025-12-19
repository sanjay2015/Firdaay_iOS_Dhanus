//
//  ShowcaseViewModel.swift
//  FridaayOttCore
//
//  Created by Inovatrik on 08/03/24.
//

public class ShowcaseViewModel: BaseViewModel{
    @Inject
    var showcaseDataSource: ShowcaseDataSource?
    
    @Published var showcaseResponseModel: ShowcaseResponseModel?
    
    public var isShowLoaderView:Bool = false
    
    public override init() {
        super.init()
        loaderCallabck = { show in
            self.isShowLoaderView = show
        }
    }
    
    //CALL SHOWCASE IMAGES URL LIST
    public func callShowcaseImageUrlList(viewCallBack:@escaping ()->Void,viewErrorCallBack:@escaping (ErrorResponseModel)->Void){
        printLog("Entered Showcase Image URL List >>>>")
        showcaseDataSource?.showcaseImageUrls(responseCallBack: {
            self.showcaseResponseModel = self.showcaseDataSource?.showcaseResponseModel()
            print("Showcase Image URL List called")
            viewCallBack()
        }, errorResponseCallBack: {errorData in
            viewErrorCallBack(errorData)
        })
    }
    
    
    public func getShowcaseImageUrlListCount()->Int{
        return (self.showcaseResponseModel ?? []).count
    }
    
    public func getShowcaseImageURL(index:Int) -> String {
        return self.showcaseResponseModel?[index].img ?? ""
    }
    
}
