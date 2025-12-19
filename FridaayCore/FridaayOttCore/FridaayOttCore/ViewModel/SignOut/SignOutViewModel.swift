//
//  SignOutViewModel.swift
//  FridaayOttCore
//
//  Created by Inovatrik on 26/07/24.
//

public class SignOutViewModel: BaseViewModel{
    @Inject
    var signOutDataSource: SignOutDataSource?
    
    @Published  var signoutReponseModel: SignOutReponseModel?
    
    
    public var isShowLoaderView:Bool = false
    
    public override init() {
        super.init()
        loaderCallabck = { show in
            self.isShowLoaderView = show
        }
    }
    
    // CALL SIGN OUT API
    
    public func callSignOut(viewCallBack:@escaping ()->Void,viewErrorCallBack:@escaping (ErrorResponseModel)->Void){
        printLog("Entered Sign Out API call >>>>")
        signOutDataSource?.signOut(responseCallBack: {
            self.signoutReponseModel = self.signOutDataSource?.signOutResponseModel()
            print("Sign Out called")
            viewCallBack()
        }, errorResponseCallBack: {errorData in
            viewErrorCallBack(errorData)
        })
    }
}
