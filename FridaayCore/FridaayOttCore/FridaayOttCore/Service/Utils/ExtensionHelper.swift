//
//  File.swift
//  FridaayOttCore
//
//  Created by InovatrikPc on 31/08/23.
//

import Foundation
import UIKit
import CommonCrypto

extension Data {
    public var sha256: String {
        hexStringFromData(input: digest(input: self as NSData))
    }

    private func digest(input: NSData) -> NSData {
        let digestLength = Int(CC_SHA256_DIGEST_LENGTH)
        var hash = [UInt8](repeating: 0, count: digestLength)
        CC_SHA256(input.bytes, UInt32(input.length), &hash)
        return NSData(bytes: hash, length: digestLength)
    }

    private func hexStringFromData(input: NSData) -> String {
        var bytes = [UInt8](repeating: 0, count: input.length)
        input.getBytes(&bytes, length: input.length)

        var hexString = ""
        for byte in bytes {
            hexString += String(format: "%02x", UInt8(byte))
        }

        return hexString
    }
}

public enum StringMarkers: String {
    case bold = "{b}"
    case red = "{red}"
}

public extension Array {
    func chunked(into size: Int) -> [[Element]] {
        return stride(from: 0, to: count, by: size).map {
            Array(self[$0 ..< Swift.min($0 + size, count)])
        }
    }
}

public extension String {
    var sha256: String? {
        self.data(using: String.Encoding.utf8)?.sha256
    }
    static let emailRegex = "([a-zA-Z0-9.!#$%&amp;'^_`+{}~-]+@([a-zA-Z0-9-]+\\.)+[a-zA-Z0-9-]{2,})"
    static let phoneRegex = "^[\\s\\-\\(\\)]*(\\+|00)[\\s\\-\\(\\)]*[1-9][0-9\\s\\-\\(\\)]+$"
    static let nonBreakingSpace = "\u{00a0}"

    var localizedDirection: String {
        String.localizedStringWithFormat("%@", self)
    }

    var replacedArabicDigitsWithEnglish: String {
        var str = self
        let map = ["٠": "0",
                   "١": "1",
                   "٢": "2",
                   "٣": "3",
                   "٤": "4",
                   "٥": "5",
                   "٦": "6",
                   "٧": "7",
                   "٨": "8",
                   "٩": "9"]
        map.forEach { str = str.replacingOccurrences(of: $0, with: $1) }
        return str.localizedDirection
    }

    func height(for width: CGFloat, with attributes: [NSAttributedString.Key: Any]? = nil) -> CGFloat {
        let constraintRect = CGSize(width: width, height: .greatestFiniteMagnitude)
        let boundingBox = description.boundingRect(with: constraintRect,
                                                   options: .usesLineFragmentOrigin,
                                                   attributes: attributes,
                                                   context: nil)
        return ceil(boundingBox.height)
    }

    func truncate(length: Int, isRTL: Bool = false) -> String {
        guard count > length else {
            return self
        }
        let lengthMinusDots = length - 3
        return isRTL ? "...\(prefix(lengthMinusDots))" : "\(prefix(lengthMinusDots))..."
    }

    func containsArabicCharacters() -> Bool {
        NSPredicate(format: "SELF MATCHES %@", "(?s).*\\p{Arabic}.*")
            .evaluate(with: self)
    }

    func rangesToMark(with marker: StringMarkers) -> [Range<String.Index>]? {
        let substrings = self.components(separatedBy: marker.rawValue)
        let markedSubstrings = stride(from: 1, to: substrings.count, by: 2).map { substrings[$0] }

        guard markedSubstrings.isEmpty == false else {
            return nil
        }

        var rangesToMark = [Range<String.Index>]()
        var lastRange: Range<String.Index>?
        markedSubstrings.forEach { substring in
            let startingIndex: String.Index = lastRange?.upperBound ?? startIndex
            lastRange = range(of: substring, options: .literal, range: startingIndex ..< endIndex)

            if let range = lastRange {
                rangesToMark.append(range)
            }
        }

        return rangesToMark.isEmpty ? nil : rangesToMark
    }

    func capitalizingFirstLetter() -> String {
        prefix(1).capitalized + dropFirst()
    }

    mutating func capitalizeFirstLetter() {
        self = self.capitalizingFirstLetter()
    }

    var capitalizedAndJoined: String {
        capitalized.replacingOccurrences(of: " ", with: "")
    }

    /// Please be aware that determines all text. Not part of the text!
    func startingWithDirectionUnicodeMarkup(isRTLEnabled: Bool) -> String {
        let character = isRTLEnabled ? UnicodeLiteral.rightToLeftMark.rawValue : UnicodeLiteral.leftToRightMark.rawValue
        return String(character) + self
    }

    var lastUrlComponent: String? {
        URL(string: self)?.lastPathComponent
    }

    var isValidEmail: Bool {
        let regex = String.emailRegex
        let test = NSPredicate(format: "SELF MATCHES %@", "^\(regex)$")
        return test.evaluate(with: self)
    }

    var isValidPhoneNumber: Bool {
        let regex = String.phoneRegex
        let test = NSPredicate(format: "SELF MATCHES %@", "^\(regex)$")
        return test.evaluate(with: self)
    }

    var normalizedPhoneNumber: String? {
        guard isValidPhoneNumber else { return nil }
        return replacingOccurrences(of: " ", with: "")
            .replacingOccurrences(of: "-", with: "")
            .replacingOccurrences(of: "+", with: "")
            .replacingOccurrences(of: "^0+", with: "", options: .regularExpression) // removes leading zeros
    }

    var normalizedEmailAddress: String? {
        guard isValidEmail else { return nil }
        return lowercased()
    }

//    var sha256: String? {
//        self.data(using: String.Encoding.utf8)?.sha256
//    }

    var sanitized: String {
        replacingOccurrences(of: String.emailRegex, with: "email@sanitised", options: .regularExpression, range: nil)
    }

    var padded: String {
        "\u{00A0}\(self)\u{00A0}"
    }
    var rightPadded: String {
        "\(self)\u{00A0}"
    }

    var searchTermFormatted: String {
        self.replacingOccurrences(of: String.nonBreakingSpace, with: " ")
            .replacingOccurrences(of: ":", with: "\\:")
    }

    func components(withMaxLength length: Int) -> [String] {
        stride(from: 0, to: count, by: length).map {
            let start = index(startIndex, offsetBy: $0)
            let end = index(start, offsetBy: length, limitedBy: endIndex) ?? endIndex
            return String(self[start..<end])
        }
    }

    func index<S: StringProtocol>(of string: S, options: String.CompareOptions = []) -> Index? {
        range(of: string, options: options)?.lowerBound
    }

    func endIndex<S: StringProtocol>(of string: S, options: String.CompareOptions = []) -> Index? {
        range(of: string, options: options)?.upperBound
    }

    func indices<S: StringProtocol>(of string: S, options: String.CompareOptions = []) -> [Index] {
        ranges(of: string, options: options).map(\.lowerBound)
    }

    func ranges<S: StringProtocol>(of string: S, options: String.CompareOptions = []) -> [Range<Index>] {
        var result: [Range<Index>] = []
        var startIndex = self.startIndex
        while startIndex < endIndex,
            let range = self[startIndex...]
                .range(of: string, options: options) {
                result.append(range)
                startIndex = range.lowerBound < range.upperBound ? range.upperBound :
                    index(range.lowerBound, offsetBy: 1, limitedBy: endIndex) ?? endIndex
        }
        return result
    }
}

public extension Optional where Wrapped: StringProtocol {
    var orEmpty: Wrapped {
        self ?? Wrapped(stringLiteral: "")
    }
}

public extension Array where Element == String {
    var joinedByColon: String {
        joined(separator: ":")
    }

    var joinedByPeriod: String {
        joined(separator: ".")
    }
}
