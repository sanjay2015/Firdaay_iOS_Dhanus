//
//  File.swift
//  FridaayOttCore
//
//  Created by InovatrikPc on 01/09/23.
//

import Foundation
public typealias showAlert = (ErrorResponseModel)->Void
public typealias initNavigation = (Bool)->Void
public typealias showLoader = (Bool)->Void
public typealias pageNavigation = (AppScreens)->Void



public var alertCallabck:showAlert?
public var loaderCallabck:showLoader?
public var initNavigationControl:initNavigation?

