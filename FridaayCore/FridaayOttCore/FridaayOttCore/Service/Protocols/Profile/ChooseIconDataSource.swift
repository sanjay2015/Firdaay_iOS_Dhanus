//
//  ChooseIconDataSource.swift
//  FridaayOttCore
//
//  Created by Uthiramoorthy Manickam on 11/09/23.
//

import Foundation


protocol ChooseIconDataSource:AnyObject {
    func getChooseIconReponseModel() -> ChooseIconResponse
    
    func chooseProfileIcon(responseCallBack: @escaping ()->Void,errorResponseCallBack: @escaping  (ErrorResponseModel)->Void)
}
