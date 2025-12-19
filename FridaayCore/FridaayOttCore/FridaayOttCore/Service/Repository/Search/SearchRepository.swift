//
//  SearchRepository.swift
//  FridaayOttCore
//
//  Created by Uthiramoorthy Manickam on 20/09/23.
//

import Foundation


class SearchRepository: SearchDataSource {
    
    @Inject
    private var networkManager: NetworkProtocol!
    
    var postSearchTitleResponseModel: SearchTitleResponseModel?
    
    func searchTitleResponseModel() -> SearchTitleResponseModel {
        return postSearchTitleResponseModel!
    }
    
    func searchTitle(genres: String, language: String, preference: String, search: String, sort_by: String, title: String, viewer_id: String, pageCount:Int,limit:Int,responseCallBack: @escaping () -> Void, errorResponseCallBack: @escaping (ErrorResponseModel) -> Void) {
        print("Trigger SearchRepository")
        let searchTitleRequestModel = SearchTitleRequestModel(genres: genres, language: language, preference: preference, search: search, sort_by: sort_by, title: title, viewer_id: viewer_id)
        
        networkManager.request(request: Router.performSearchTitle(searchTitleRequestModel,pageCount,limit), type: ResponseSource<SearchTitleResponseModel>.self, completionHandler: {result in
            self.postSearchTitleResponseModel = (result as? SearchTitleResponseModel)
            responseCallBack()
        }, completionErrorHandler: {errorData in errorResponseCallBack(errorData)}, isShowLoader: true,ignoreErrorCode: 202)
    }
 
}
