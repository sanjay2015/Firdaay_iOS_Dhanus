//
//  DownloadTableViewCell.swift
//  SampleApp
//
//  Created by Ashley Dsouza on 06/09/17.
//  Copyright © 2017 Saranyu Technologies. All rights reserved.
//

//  Copyright © 2017 Saranyu Technologies. All rights reserved.
//

import Foundation
//  Copyright © 2017 Saranyu Technologies. All rights re served.
//

import UIKit
import InstaPlaySDK
    
class DownloadTableViewCell: UITableViewCell {
    
    @IBOutlet weak var urlLabel: UILabel!
    @IBOutlet weak var idlabel: UILabel!
    @IBOutlet weak var progressLabel: UILabel!
    
    func setupCell(url:String,id:String,progress:Float,state:InstaPlayDownloadState)
    {
        urlLabel?.text = url
        idlabel?.text = id
        progressLabel?.text = "State: \(state.desc) \(progress)"
    }
    
}
