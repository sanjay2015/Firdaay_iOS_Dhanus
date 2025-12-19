//
//  NetworkManager.swift
//  FridaayOttCore
//
//  Created by InovatrikPc on 28/09/23.
//

import Foundation

import Alamofire

public class NetworkManagerTest {
    public  static let shared = NetworkManagerTest()
    private init(){}
    let manager = NetworkReachabilityManager(host: "www.apple.com")
    fileprivate var isInternetReachable = false
    
    
    public  func startMonitoring( callback:@escaping (Bool)->Void ) {
            manager?.startListening(onQueue: DispatchQueue.main, onUpdatePerforming: { (status) in
                switch status {
                case .notReachable:
                    callback(false)
                case .reachable(.ethernetOrWiFi):
                    callback(true)
                case .reachable(.cellular):
                    callback(true)
                  default:
                    callback(false)
                    break
                }
            })
        }
}


