//
//  Extensions.swift
//  MissionOTT
//
//  Created by Ishika Gupta on 02/03/2023.
//

import Foundation

extension String {
    func capitalizeFirstLetter() -> String {
        return self.prefix(1).uppercased() + self.lowercased().dropFirst()
    }
    
    func getYearFromDateStr() -> Int? {
        let dateString = self
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        guard let date = formatter.date(from: dateString) else {
            return nil
        }
        
        formatter.dateFormat = "yyyy"
        let year = formatter.string(from: date)
        return Int(year) ?? nil
    }
}
