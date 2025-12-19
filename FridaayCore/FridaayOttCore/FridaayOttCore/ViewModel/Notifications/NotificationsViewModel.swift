//
//  NotificationsViewModel.swift
//  FridaayOttCore
//
//  Created by Uthiramoorthy on 27/09/23.
//

public class NotificationsViewModel: BaseViewModel{
    
    @Inject
    var notificationsDataSource : NotificationsDataSource?
    
    @Inject
    var userDefaults : UserDefaultSource
    
   @Published  var notificationsReponseModel: NotificationsResponseModel?
    
    public var isShowLoaderView:Bool = false
    
    public override init() {
        super.init()
        loaderCallabck = { show in
            self.isShowLoaderView = show
        }
    }
    
    //CALL NOTIFICATIONS LIST
    public func callNotificationsList(viewCallBack:@escaping ()->Void,viewErrorCallBack:@escaping (ErrorResponseModel)->Void){
        printLog("Entered Notifications List>>")
        notificationsDataSource?.notificationsList(responseCallBack: {
            self.notificationsReponseModel = self.notificationsDataSource?.notificationsResponseModel()
            print("Notifications List called")
            viewCallBack()
        }, errorResponseCallBack: {errorData in
            viewErrorCallBack(errorData)
        })
    }
    
    public func getNotificationsListCount()->NotificationsResponseModel{
        return self.notificationsReponseModel ?? []
    }
    
    public func getNotificationsList()->NotificationsResponseModel{
        return self.notificationsReponseModel ?? []
    }
    
    public func getNotificationBannerImage(index:Int)-> String
    {
        printLog(" getNotificationBannerImage \(self.notificationsReponseModel?[index].image ?? "")")
        return self.notificationsReponseModel?[index].image ?? ""
    }
    public func getNotificationMovieTitle(index:Int)-> String
    {
        return self.notificationsReponseModel?[index].title ?? ""
    }
    public func getNotificationMovieDescription(index:Int)-> String
    {
        return self.notificationsReponseModel?[index].description ?? ""
    }
    
    public func getVideoIdFromNotifications(index:Int)-> String
    {
        self.notificationsReponseModel?[index].videoID ?? ""
    }
    
    public func getSubVideoIdFromNotifications(index:Int)-> String
    {
        self.notificationsReponseModel?[index].subVideoID ?? ""
    }
}
