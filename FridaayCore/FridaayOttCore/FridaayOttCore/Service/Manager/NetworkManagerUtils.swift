//
//  NetworkManager.swift
//  FridaayOttCore
//
//  Created by InovatrikPc on 30/08/23.
//

import Foundation
import Alamofire

class NetworkManagerUtils: NetworkProtocol {
    
    static let manager: Session = {
        let configuration = URLSessionConfiguration.default
        configuration.timeoutIntervalForRequest = NetworkConstants.requestTimeout
        
        return Session(configuration: configuration)
    }()
    
    func request<T>(request: Alamofire.URLRequestConvertible, type: ResponseSource<T>.Type, completionHandler: @escaping (Any) -> Void,completionErrorHandler: @escaping(ErrorResponseModel) -> Void,isShowLoader: Bool = true,ignoreErrorCode:Int = 0) where T : Decodable {
        if(isShowLoader){
            print(" loder callback called in Network Uitls \(loaderCallabck != nil)")
            loaderCallabck?(true)
        }
        if(loaderCallabck == nil){
            printLog(" loader calll back nil values \(isShowLoader)")
        }else{
            printLog(" loader calll back NOt nil values --------------- \(isShowLoader)")
        }
        NetworkManagerUtils.manager.request(request).responseDecodable(of:type) {(response) in
            if(isShowLoader) {
            loaderCallabck?(false)
        }
            printLog("API EndPoint URL --> \(String(describing: response.self.request.unsafelyUnwrapped))")
                        
            printLog("API Response --> \(String(describing: response.self.debugDescription))")
            switch response.result{
            case .success(let data  ):
                switch data.statusInt {
                case 200,302:
                    completionHandler(data.body ??  {})
                    printLog("API Status in NetworkManagerUtils -> \(data.statusInt ?? 0)")
                case 303:
                    completionHandler(["data":data.body ,"Status":data.statusInt ?? 0])
                    printLog("303 API Status in NetworkManagerUtils -> \(data.statusInt ?? 0)")
                case .none:
                    printLog("none")
                case .some(_):
                    if(data.statusInt != ignoreErrorCode){
                        let errorModel = ErrorResponseModel(errorMessage: data.message,errorCode: data.statusInt!,errorStatusInt: data.statusInt!)
                        completionErrorHandler(errorModel)
                        
                        alertCallabck?(errorModel)
                        printLog("some")
                    }else{
                       
                    }
                }
            case .failure(let error):
                printLog("Values of error \(error)")
            }
        }
        
        
    }
    
    
    func arrayResponserequest<T>(request: Alamofire.URLRequestConvertible, type: ArrayResponseSource<T>.Type, completionHandler: @escaping (Any) -> Void,completionErrorHandler: @escaping(ErrorResponseModel) -> Void,isShowLoader: Bool = true,ignoreErrorCode:Int = 0) where T : Decodable {
        if(isShowLoader){
            loaderCallabck?(true)
        }
        if(loaderCallabck == nil){
            printLog(" loader calll back nil values \(isShowLoader)")
        }else{
            printLog(" loader calll back NOt nil values --------------- \(isShowLoader)")
        }
        NetworkManagerUtils.manager.request(request).responseDecodable(of:type) {(response) in
            if(isShowLoader) {
            loaderCallabck?(false)
        }
            printLog("API EndPoint URL --> \(String(describing: response.self.request.unsafelyUnwrapped))")
                        
            printLog("API Response --> \(String(describing: response.self.debugDescription))")
            switch response.result{
            case .success(let data  ):
                switch data.statusInt {
                case 200,300,302:
                    completionHandler(data.body ??  {})
                case .none:
                    printLog("none")
                case .some(_):
                    printLog("\(String(describing: data.statusInt)) >>>Network code>>> \(ignoreErrorCode)>> \(data.statusInt != ignoreErrorCode)")
                    if(data.statusInt != ignoreErrorCode){
                        
                        printLog("enter true status \(alertCallabck != nil)")

                    let errorModel = ErrorResponseModel(errorMessage: data.message,errorCode: data.statusInt!,errorStatusInt: data.statusInt!)
                    completionErrorHandler(errorModel)
                    
                    alertCallabck?(errorModel)
                    }else{
                        printLog("enter false status")

                    }
                    printLog("some")
                }
            case .failure(let error):
                printLog("Values of error \(error)")
            }
        }
        
        
    }
    
    func decodeJSON<T: Codable>(data: Data, type: T.Type) throws -> T {
        let decoder = JSONDecoder()
        let decodedObject = try decoder.decode(type, from: data)
        return decodedObject
    }
    
    
}
