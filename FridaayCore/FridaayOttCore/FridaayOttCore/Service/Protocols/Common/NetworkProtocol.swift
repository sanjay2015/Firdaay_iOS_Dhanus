//
//  NetworkProtocol.swift
//  FridaayOttCore
//
//  Created by InovatrikPc on 30/08/23.
//


import  Alamofire

protocol NetworkProtocol {
    func request<T:Decodable>(request: URLRequestConvertible, type:ResponseSource<T>.Type,completionHandler: @escaping(Any) -> Void,completionErrorHandler: @escaping(ErrorResponseModel) -> Void,isShowLoader:Bool,ignoreErrorCode:Int)
    func arrayResponserequest<T:Decodable>(request: URLRequestConvertible, type:ArrayResponseSource<T>.Type,completionHandler: @escaping(Any) -> Void,completionErrorHandler: @escaping(ErrorResponseModel) -> Void,isShowLoader:Bool,ignoreErrorCode:Int)
}
