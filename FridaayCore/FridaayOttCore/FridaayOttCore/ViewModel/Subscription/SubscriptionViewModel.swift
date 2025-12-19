//
//  SubscriptionViewModel.swift
//  FridaayOttCore
//
//  Created by Inovatrik on 09/01/24.
//

public class SubscriptionViewModel: BaseViewModel{
    @Inject
    var subscriptionDataSource : SubscriptionDataSource?
    
    @Inject
    var userDefaults : UserDefaultSource
    
   @Published  var subscriptionReponseModel: SubscriptionResponseModel?
    
    public var isShowLoaderView:Bool = false
    @Published var selectedCurrency: String = "USD"
    @Published var currencySymbol: String = "$"
   

    
    public override init() {
        super.init()
        loaderCallabck = { show in
          self.isShowLoaderView = show
        }
    }
    
    //CALL SUBSCRIPTION ITEMS LIST
    public func callSubscriptionItemList(viewCallBack:@escaping ()->Void,viewErrorCallBack:@escaping (ErrorResponseModel)->Void){
        printLog("Entered Subscription Items List >>>>")
        subscriptionDataSource?.subscriptionItemsList(responseCallBack: {
            self.subscriptionReponseModel = self.subscriptionDataSource?.subscriptionResponseModel()
            print("Subscription Items List called")
            viewCallBack()
        }, errorResponseCallBack: {errorData in
            viewErrorCallBack(errorData)
        })
    }
    
    
    public func getSubscriptionItemsListCount()->Int{
        return (self.subscriptionReponseModel ?? []).count
    }
    
    public func getSubscriptionTitle(parentIndex:Int) -> String {
        return self.subscriptionReponseModel?[parentIndex].title ?? ""
    }
    
    public func getSubscriptionVideoQuality(parentIndex:Int) -> String {
        return self.subscriptionReponseModel?[parentIndex].videoQuality ?? ""
    }
    
    public func getSubscriptionVideoResolution(parentIndex:Int) -> String {
        return self.subscriptionReponseModel?[parentIndex].resolution ?? ""
    }
    
    public func getSubscriptionDeviceCount(parentIndex:Int) -> String {
        return self.subscriptionReponseModel?[parentIndex].noOfDevices ?? ""
    }
    
    public func getSubscriptionSupportedDevices(parentIndex:Int,index:Int) -> String {
        return self.subscriptionReponseModel?[parentIndex].nameOfDevices?[index].name ?? ""
    }
    
    public func getSubscriptionPackageDays(parentIndex:Int) -> String {
        return self.subscriptionReponseModel?[parentIndex].packageDays ?? ""
    }
    
    public func getSubscriptionPackagePrice(parentIndex:Int) -> String {
        return self.subscriptionReponseModel?[parentIndex].packagePrice ?? ""
    }
    
    public func getSubscriptionDevicesNameCount(parentIndex:Int) -> Int {
        return (self.subscriptionReponseModel?[parentIndex].nameOfDevices ?? []).count
    }
    
    public func getSubscriptionDetailsId(parentIndex:Int) -> String {
        return self.subscriptionReponseModel?[parentIndex].id ?? ""
    }
    public func getSubscriptionProductId(parentIndex:Int) -> String {
        return self.subscriptionReponseModel?[parentIndex].iosPackageId ?? ""
    }
    public func saveSubcriptionTransaction(trans:String, callBack:@escaping ()->Void)
    {
        print("saveSubcriptionTransaction called Data:  \(trans)")

        if let jsonData = trans.data(using: .utf8) {
            // Decode JSON data into an instance of SaveSubscriptionRequestModel
            do {
                let decoder = JSONDecoder()
                let saveSubcriptionRequest = try decoder.decode(SaveSubscriptionRequestModel.self, from: jsonData)
                print("Decoded Data:", saveSubcriptionRequest)
            
                subscriptionDataSource?.postSaveSaveSubcriptionDetails(saveSubscriptionRequestModel: saveSubcriptionRequest, responseCallBack: {
            print("Payment Subcription saved")
                    callBack()
        }, errorResponseCallBack: { ErrorResponseModel in
            print("Subcription faild \(ErrorResponseModel) ")
        })
            } catch {
                print("Error decoding JSON:", error)
            }
            }
    }
    
    public func getCurrenctType(parentIndex:Int) -> String {
        
        return self.subscriptionReponseModel?[parentIndex].currencyCode ?? ""
    }
    
    
    public func getSymbol(parentIndex:Int) -> String? {
        let locale = NSLocale(localeIdentifier: self.subscriptionReponseModel?[parentIndex].currencyCode ?? "")
        return locale.displayName(forKey: NSLocale.Key.currencySymbol, value: self.subscriptionReponseModel?[parentIndex].currencyCode ?? "")
    }
}
