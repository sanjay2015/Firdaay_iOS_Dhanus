import Foundation

struct Languages: Codable {
	let languageCode: String?
	let languageName: String?
    let qLangCode: String?
	enum CodingKeys: String, CodingKey {
		case languageCode = "LanguageCode"
		case languageName = "LanguageName"
        case qLangCode = "QLangCode"
	}

	init(from decoder: Decoder) throws {
		let values = try decoder.container(keyedBy: CodingKeys.self)
		languageCode = try? values.decodeIfPresent(String.self, forKey: .languageCode)
		languageName = try? values.decodeIfPresent(String.self, forKey: .languageName)
        qLangCode = try? values.decodeIfPresent(String.self, forKey: .qLangCode)
	}
    
    init(languageCode: String, languageName: String, qLangCode: String) {
        self.languageCode = languageCode
        self.languageName = languageName
        self.qLangCode = qLangCode
    }
}

extension Languages: Equatable {
    static func == (lhs: Languages, rhs: Languages) -> Bool {
        return lhs.languageName == rhs.languageName
            && lhs.languageCode == rhs.languageCode
    }
}
