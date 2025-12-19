//
//  SaveDeviceTokenViewModel.swift
//  FridaayOttCore
//
//  Created by Inovatrik on 02/07/24.
//

public class SaveDeviceTokenViewModel: BaseViewModel{
    
    @Inject
    var saveDeviceTokenDataSource: SaveDeviceTokenDataSource?
    
    @Inject
    var userDefaults: UserDefaultSource
    
    @Published var saveDeviceTokenReponseModel: SaveDeviceTokenResponseModel?
    
    @Published public var FCM_Token: String = ""
    @Published public var device: String = "ios"
    @Published public var user_token: String = ""
    
    @Published public var isShowLoaderView:Bool = false
    
    public override init() {
        super.init()
        FCM_Token = Resolver.shared.resolve(UserDefaultSource.self).fcmToken
        loaderCallabck = { show in
            self.isShowLoaderView = show
        }
    }
    
    public func callSaveDeviceToken(FcmToken:String, device:String,user_token:String, viewCallBack:@escaping ()->Void,viewErrorCallBack:@escaping (ErrorResponseModel)->Void){
        printLog("Entered Save Device Token function >>>")
        loaderCallabck = { show in
            self.isShowLoaderView = show
        }
        saveDeviceTokenDataSource?.saveDeviceToken(FCMTOKEN: FCM_Token, device: device, userToken: user_token, responseCallBack: {
            self.saveDeviceTokenReponseModel = self.saveDeviceTokenDataSource?.saveDeviceTokenRepsonseModel()
            print("Save Device Token called")
            viewCallBack()
        }, errorResponseCallBack: {errorData in
            viewErrorCallBack(errorData)
        })
    }
}
