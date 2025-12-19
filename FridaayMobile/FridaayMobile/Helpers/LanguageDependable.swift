//  LanguageDependable.swift
//  //  MissionOTT
//
//  Created by Ishika Gupta on 02/03/2023.
//

import UIKit

final class LanguageDependable<Value> {
    let leftToRight: Value
    let ritghtToLeft: Value

    init(_ leftToRight: Value, _ ritghtToLeft: Value) {
        self.leftToRight = leftToRight
        self.ritghtToLeft = ritghtToLeft
    }

    func callAsFunction(for isRTLEnabled: Bool = false) -> Value {
        isRTLEnabled ? ritghtToLeft : leftToRight
    }
}

@propertyWrapper
struct LanguageDependableValue<Value> {
    private let value: LanguageDependable<Value>

    var wrappedValue: Value { value() }

    init(_ leftToRight: Value, _ rightToLeft: Value) {
        value = .init(leftToRight, rightToLeft)
    }
}
