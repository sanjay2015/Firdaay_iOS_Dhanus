//  SceneEvent.swift
//  Core iOS

import Foundation

public protocol SceneEvent {
    associatedtype ViewModel
    associatedtype ViewModelToCoordinator
}
