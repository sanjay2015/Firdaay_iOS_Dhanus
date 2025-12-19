//
//  SearchDataSource.swift
//  FridaayOttCore
//
//  Created by Uthiramoorthy Manickam on 20/09/23.
//

import Foundation

protocol SearchDataSource: AnyObject {
    func searchTitleResponseModel()-> SearchTitleResponseModel
    
    func searchTitle(genres: String,language: String,preference: String,search: String,sort_by: String,title: String,viewer_id: String,pageCount:Int,limit:Int,responseCallBack: @escaping ()->Void , errorResponseCallBack: @escaping (ErrorResponseModel)->Void)
}
