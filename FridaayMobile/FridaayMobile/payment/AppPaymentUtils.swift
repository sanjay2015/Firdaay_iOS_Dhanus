//
//  AppPaymentUtils.swift
//  FridaayMobile
//
//  Created by Inovatrik on 17/05/24.
//

import Foundation
import StoreKit
import FridaayOttCore
class AppPaymentUtils : NSObject,SKProductsRequestDelegate {
    func productsRequest(_ request: SKProductsRequest, didReceive response: SKProductsResponse) {
        print(" request data came \(response)")
    }
    
    func request(_ request: SKRequest, didFailWithError error: Error) {
        print(" request data error \(error)")
    }
    
    var products:[Product]?
    var successCallBack:(String) -> Void = {_ in }
    
    func getProducts( productIDs: [String] ,callBack:@escaping (String) -> Void) async
    {
        successCallBack = callBack
        do {
//            let productIdentifiers: Set<String> = Set(productIDs)
//                  let request = SKProductsRequest(productIdentifiers: productIdentifiers)
//            request.delegate = self
//            request.start()
       // let productIDs: [String] = ["fridaay_subscription_1y"]
        print(" product list productIDs called \(productIDs)")
        print(" product list TestId \(isInSandboxEnvironment())")

            self.products = try await Product.products(for: productIDs)
            print(" product list catched \(String(describing: products))")
            if(products != nil && (products?.count ?? 0) > 0){
                await buyProduct(products![0])
            }
        } catch {
                    print("Failed to fetch products!")
                }
    }
    func isInSandboxEnvironment() -> Bool {
        return SKPaymentQueue.default().transactions.contains { transaction in
            print("test account type \(transaction)")
            return transaction.transactionState == .purchasing && transaction.payment.productIdentifier.starts(with: "com.apple")
        }
    }
    func buyProduct(_ product: Product) async {
            do {
                let result = try await product.purchase()
                print("result to success products! \(result)")
                switch result {
                case let .success(.verified(transaction)):
                    // Successful purhcase
                    let trans: () = await transaction.finish()
                    print(" \(product.displayPrice) \(transaction) result to success products!  tansaction finish \(trans)")
                   
                    
                    let jsonString = """
                    {
                       
                     "deviceVerificationNonce":"\(transaction.deviceVerificationNonce)",  "inAppOwnershipType":"\(transaction.ownershipType.rawValue)",
                        "originalPurchaseDate":"\(transaction.originalPurchaseDate)","originalTransactionID":"\(transaction.originalID)", "productID":"\(transaction.productID)",
                        "purchaseDate":"\(transaction.purchaseDate)",
                        "purchasedQuantity": \(transaction.purchasedQuantity),
                        "signedDate": "\(transaction.signedDate)",
                     "transactionID":"\(transaction.id)", "type":"\(transaction.productType.rawValue)",
                    "package_id":"\(transaction.productID)",
                        "content_id":"",
                        "payment_amount":"\(product.displayPrice)",
                        "payment_status":"Success ",
                        "source":"ios"
                    
                    }
                    """
                    successCallBack(jsonString)
                case let .success(.unverified(_, error)):
                    // Successful purchase but transaction/receipt can't be verified
                    // Could be a jailbroken phone
                    print("Unverified purchase. Might be jailbroken. Error: \(error)")
                    break
                case .pending:
                    // Transaction waiting on SCA (Strong Customer Authentication) or
                    // approval from Ask to Buy
                    break
                case .userCancelled:
                    // ^^^
                    print("User Cancelled!")
                    break
                @unknown default:
                    print("Failed to purchase the product!")
                    break
                }
            } catch {
                print("Failed to purchase the product!")
            }
        }
}
