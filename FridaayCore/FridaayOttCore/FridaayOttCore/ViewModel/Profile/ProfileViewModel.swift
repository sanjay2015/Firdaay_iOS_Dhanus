//
//  ProfileResponseModel.swift
//  FridaayOttCore
//
//  Created by InovatrikPc on 07/09/23.
//

public class ProfileViewModel: BaseViewModel{
    
    @Inject
    var profileDataSource: ProfileDataSource?
    @Inject
    var userDefaults: UserDefaultSource?
    @Published public var profileResponseModel:ProfileResponseModel?
    
    @Published  public  var isShowLoaderView:Bool = false
    
    public override init() {
        super.init()
        loaderCallabck = { show in
            self.isShowLoaderView = true
        }
    }
    
    public func callGetProfile(viewCallBack:@escaping ()->Void,viewErrorCallBack:@escaping (ErrorResponseModel)->Void){
        profileDataSource?.getProfile(responseCallBack:{
            self.profileResponseModel = self.profileDataSource?.getProfileResponseModel()
           // self.objectWillChange.send()
            viewCallBack()
        },errorResponseCallBack: {errorData in
            viewErrorCallBack(errorData)
        })
        
    }
    
    public    func getProfileMemberListCount()->Int{
        return (profileResponseModel?.member!.count) ?? 0
    }
    
    
    public  func getProfileMemberItem(index:Int)->MemberList
    {
        return (profileResponseModel?.member![index])!
    }
    
    public  func getProfileMemberId(index:Int)->String
    {
        return (profileResponseModel?.member![index].id)!
    }
    
    public  func getProfileMemberItemList()->[String]
    {
        var user_list = profileResponseModel?.member?.map{$0.icon!} ?? []
        //          if(user_list.count<5){
        user_list.append("Add")
        //          }
        return user_list
    }
    
    public  func getProfileMemberItemListOne()->[String]
    {
        var user_list = profileResponseModel?.member?.map{$0.icon!} ?? []
        return user_list
    }
    
    public  func getProfileMemberIcon(index:Int)->String
    {
        return profileResponseModel?.member?[index].icon ?? ""

    }
}
