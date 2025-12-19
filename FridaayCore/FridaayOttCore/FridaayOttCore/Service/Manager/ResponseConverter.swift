//
//  ResponseConverter.swift
//  FridaayOttCore
//
//  Created by InovatrikPc on 30/08/23.
//

import Foundation

//struct ResponseSource<T>: Decodable where T: Decodable {
    
    protocol ApiResponseDecodable: Decodable & Keyable { }

    protocol Keyable {
        
        static var codingKey: String { get }
        
    }

struct ResponseSource<T>: Decodable where T: ApiResponseDecodable {
        
        var status: Status {
            print("Status code update ")
            if statusInt == 1 || statusInt == 0 {
                
                return .success
            }
            return .failed
        }
        private(set) var statusInt: Int?
        
        private var messageString: String?
        private var messageAlternate: String?
        var message: String {
            if let messageString = messageString {
                return messageString
            } else {
                return "error_generic"
            }
        }
        
        private(set) var body: T?
        
        enum CodingKeys: String, CodingKey {
            case statusInt = "status"
            case messageString = "message"
            case messageAlternate = "Message"
            case body = "body"
            
            var stringValue: String {
                switch self {
                case .body:
                    return "body"
                default: return rawValue
                }
            }
            
        }
        
        init() {
            self.statusInt = -1
            self.messageString = "error_generic"
            self.body = nil
        }
        
        enum Status {
            
            case success
            case failed
            
        }
        
    }
func decodeJSON<T: Codable>(data: Data, type: T.Type) throws -> T {
    let decoder = JSONDecoder()
    let decodedObject = try decoder.decode(type, from: data)
    return decodedObject
}
