//
//  CommonViewModel.swift
//  FridaayOttCore
//
//  Created by InovatrikPc on 04/09/23.
//

import Foundation

public class BaseViewModel:ObservableObject{
   public var  pageCallBack:pageNavigation?

    func setLoaderCallBack(localCallBack:@escaping  showLoader)
    {
        loaderCallabck = { show in
            print(" loder callback called ()----->>")
            localCallBack(show)
        }
    }
   
}

