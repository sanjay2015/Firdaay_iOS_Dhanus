//
//  SaveSubscriptionRequestModel.swift
//  FridaayOttCore
//
//  Created by Inovatrik on 23/05/24.
//

import Foundation


public struct SaveSubscriptionRequestModel: Codable {
    var deviceVerificationNonce: String
    var inAppOwnershipType: String
    var originalPurchaseDate: String
    var originalTransactionID, productID: String
    var purchaseDate: String
    var purchasedQuantity: Int
    var signedDate: String
    var  transactionID :String
    var type: String
    var package_id:String
    var content_id:String
    var payment_amount:String
    var payment_status:String
    var source:String
   
}

