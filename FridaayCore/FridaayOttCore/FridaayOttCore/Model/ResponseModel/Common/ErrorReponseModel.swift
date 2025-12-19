//
//  ErrorRequestModel.swift
//  FridaayOttCore
//
//  Created by InovatrikPc on 04/09/23.
//

import Foundation


public struct ErrorResponseModel: Codable{
    public var errorMessage:String
    public var errorCode:Int

    private(set) var errorStatusInt:Int
    
    public  var ucErrorCode : String{
        "\(AppErrorCode(rawValue: errorStatusInt).unsafelyUnwrapped)"
    }
    public  var ucErrorCodeDescription : String{
            if(errorCode == 202){
              return errorMessage
            }else{
               return "sys_error_\(AppErrorCode(rawValue: errorStatusInt).unsafelyUnwrapped)".lowercased()
    }
        }
    
    public  var ucErrorCodeMessage : String{
        "action_error_\(AppErrorCode(rawValue: errorStatusInt).unsafelyUnwrapped)".lowercased()
    }
    
    public  var apiErrorMessage : String{
       errorMessage
    }
    init(errorMessage: String = "", errorCode: Int = 101, errorStatusInt: Int = 121) {
        self.errorMessage = errorMessage
        self.errorCode = errorCode
        self.errorStatusInt = errorStatusInt
    }
    public  var returnErrorType : ErrorType{
        switch(errorStatusInt){
        case 201,203,202,301 :
            return .warning
        case 401:
            return .error
        case 500:
            return .error
        default:
            return .error
        }
    }

    enum AppErrorCode:Int
    {
        case UC40001 = 201 //
        case UC40002 = 500 // Internal Server Error
//        case UC40003 = 203 -- Noo
//        case UC40004 = 203
//        case UC40005 = 203
//        case UC40006 = 203
//        case UC40007 = 301
        case UC40008 = 203 // Invalid Crendentials
        case UC40009 = 202 // Server Validation Error
        case UC40010 = 400 // Request Not Found
        case UC40011 = 301 // Existing User Validation Error
        case UC40012 = 401 // Customer Not Found
        case UC40013 = 300 // Customer Not Found
    }
    
    public  enum ErrorType:String
    {
        case error = "exclamationmark.circle"
        case warning = "exclamationmark.triangle"
    }
}
