//
//  AddProfileViewModel.swift
//  FridaayOttCore
//
//  Created by Uthiramoorthy Manickam on 12/09/23.
//

public class AddProfileViewModel: BaseViewModel {
    @Inject
    var addProfileDataSource: AddProfileDataSource?
    @Inject
    var editProfileDataSource: EditProfileDataSource?
    @Inject
    var userDefaults: UserDefaultSource
    
    @Published public var name:String = ""
    @Published public var kids:String = ""
    @Published public var icon:String = ""
    
    @Published public var isDoneProfileEdit:Bool = false
    @Published public var isShowLoaderView:Bool = false
    @Published public var isOnChildrenRestrict:Bool = false
    
    public override init() {
        super.init()
        loaderCallabck = { show in
            print("call back values called showing \(show) ")
            self.isShowLoaderView = show
        }
    }
    
    public func callAddProfile(viewCallBack:@escaping ()->Void,viewErrorCallBack:@escaping (ErrorResponseModel)->Void){
        addProfileDataSource?.addProfile(name: name, kids: kids, icon: icon, responseCallBack: {
            print("Profile added success call")
            self.isDoneProfileEdit = true
            self.objectWillChange.send()
            viewCallBack()
        }, errorResponseCallBack: {errorData in
            viewErrorCallBack(errorData)
        })
    }
    
    public func callEditProfile(viewCallBack:@escaping ()->Void,viewErrorCallBack:@escaping (ErrorResponseModel)->Void){
        addProfileDataSource?.editProfile(profile_name: name, kids: kids, icon: icon, responseCallBack: {
            print("Edit Profile success call")
            self.isDoneProfileEdit = true
            self.objectWillChange.send()
            viewCallBack()
        }, errorResponseCallBack: {errorData in
            viewErrorCallBack(errorData)
        })
    }
    
    public func validView() -> String? {
        print("\(name) >>>> Profile Name")
        print("\(icon) >>>> Profile IconId")
        if icon.isEmpty {
            return "Profile icon image is empty"
        }
        if name.isEmpty {
            return "Profile Name is empty"
        }
        if name.count < 4{
            return "Profile Name should contains 4 characters"
        }
        return nil
    }
    
}
