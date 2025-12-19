//
//  DeleteProfileViewModel.swift
//  FridaayOttCore
//
//  Created by Uthiramoorthy Manickam on 13/09/23.
//

public class DeleteProfileViewModel: BaseViewModel {
    
    @Inject
    var deleteProfileDataSource: DeleteProfileDataSource?
    @Inject
    var userDefaults: UserDefaultSource
    
    @Published public var isShowLoaderView:Bool = false
    @Published public var isNavigateBack:Bool = false
    @Published public  var selectedUserId:String = ""

    
    public override init() {
        super.init()
        loaderCallabck = { show in
            print("call back values called showing \(show) ")
            self.isShowLoaderView = show
            
        }
    }
    
    public func callDeleteProfile(viewCallBack:@escaping ()->Void,viewErrorCallBack:@escaping (ErrorResponseModel)->Void){
        deleteProfileDataSource?.deleteProfile(userId:selectedUserId,responseCallBack: {
            print("enter success call")
            self.isNavigateBack = true
            viewCallBack()
        }, errorResponseCallBack: {errorData in
            viewErrorCallBack(errorData)
        })
    }
}

