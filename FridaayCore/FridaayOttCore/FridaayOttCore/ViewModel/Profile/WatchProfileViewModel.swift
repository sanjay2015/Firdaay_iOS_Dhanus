//
//  WatchProfileViewModel.swift
//  FridaayOttCore
//
//  Created by Uthiramoorthy Manickam on 13/09/23.
//

public class WatchProfileViewModel: BaseViewModel {
    
    @Inject
    var watchProfileDataSource: WatchProfileDataSource?
    @Inject
    var userDefaults: UserDefaultSource
    
    @Published public var isShowLoaderView:Bool = false
    @Published public  var selectedViewerId:String = ""
    
    
    public override init() {
        super.init()
        selectedViewerId = Resolver.shared.resolve(UserDefaultSource.self).memberId
        loaderCallabck = { show in
            print("call back values called showing \(show) ")
            self.isShowLoaderView = show
            
        }
    }
    
    public func callWatchProfile(viewCallBack:@escaping ()->Void,viewErrorCallBack:@escaping (ErrorResponseModel)->Void){
        watchProfileDataSource?.watchProfile(viewerId: selectedViewerId,responseCallBack: {
            print("enter success call")
            viewCallBack()
        }, errorResponseCallBack: {errorData in
            viewErrorCallBack(errorData)
        })
    }
}
