//  ExpandableLabelDelegate.swift
//  //  MissionOTT
//
//  Created by Ishika Gupta on 02/03/2023.
//

import Foundation

protocol ExpandableLabelDelegate: AnyObject {
    func didExpandLabel(_ label: ExpandableLabel)
    func didCollapseLabel(_ label: ExpandableLabel)
}
