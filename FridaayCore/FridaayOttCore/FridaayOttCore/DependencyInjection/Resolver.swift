//
//  Resolver.swift
//  FridaayOttCore
//
//  Created by InovatrikPc on 30/08/23.
//

import Foundation
import Swinject

class Resolver {
    static let shared = Resolver()
    
    //get the IOC container
    private var container = buildContainer()
    
    func resolve<T>(_ type: T.Type) -> T {
        container.resolve(T.self)!
    }
    
  
}
