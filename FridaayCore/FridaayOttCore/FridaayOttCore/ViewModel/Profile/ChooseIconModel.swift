//
//  ChooseIconModel.swift
//  FridaayOttCore
//
//  Created by Uthiramoorthy Manickam on 11/09/23.
//

import Foundation

public class ChooseIconViewModel: BaseViewModel{
    @Inject
    var chooseIconDataSource: ChooseIconDataSource?
    @Inject
    var userDefaults: UserDefaultSource?
    @Published  var chooseIconModel:ChooseIconResponseElement?
    
    @Published  public  var isShowLoaderView:Bool = false
    public override init() {
        super.init()
        loaderCallabck = {
            show in
            print("call back values called showing \(show) ")
            self.isShowLoaderView = true
        }
    }
    
    public func callChooseProfileIcon(viewCallBack:@escaping ()-> Void,viewErrorCallBack:@escaping (ErrorResponseModel)-> Void){
        chooseIconDataSource?.chooseProfileIcon(responseCallBack:{
            print("Choose Profile Icon Success Call")
            self.objectWillChange.send()
            viewCallBack()}, errorResponseCallBack: {errorData in
                viewErrorCallBack(errorData)
            })
    }
    
    //    public  func getChooseProfileIcons(index:Int)->String
    //      {
    //          print("values of user list callaed ")
    //
    //
    //          return (chooseIconDataSource?.getChooseIconReponseModel()[index].icon)!
    //      }
    //
    //    func getIconCount()-> Int
    //    {
    //        return (chooseIconDataSource?.getChooseIconReponseModel()  ?? []).count
    //    }
    public  func getChooseProfileIconslist()->[String]
    {
        print("values of user list callaed ")
        let data = (chooseIconDataSource?.getChooseIconReponseModel() ?? []).map{$0.icon!}
        return data
    }
    
    
    public  func getChooseProfileIconsId(index: Int)->String
    
    {
        var returnIdValue: String = ""
        if(chooseIconDataSource?.getChooseIconReponseModel() != nil){
            returnIdValue =  chooseIconDataSource?.getChooseIconReponseModel()[index].id ?? ""
        }
        return returnIdValue
    }
    
    public  func getChooseProfileIconsIcon(index: Int)->String
    
    {
        var returnIdValue: String = ""
        if(chooseIconDataSource?.getChooseIconReponseModel() != nil){
            returnIdValue =  chooseIconDataSource?.getChooseIconReponseModel()[index].icon ?? ""
        }
        return returnIdValue
    }
}
