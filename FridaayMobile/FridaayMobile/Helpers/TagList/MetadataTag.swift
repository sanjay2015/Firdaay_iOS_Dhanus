import UIKit

indirect enum MetadataTag {
    case text(String)
    case separator
    case image(UIImage)
    case colorImage(UIImage)
    case length(String)
    case complex([MetadataTag])
    case empty
    case forcing(String, overTag: MetadataTag)
}

extension MetadataTag: Equatable { }

extension Array where Self.Element == MetadataTag {
    func joined(separator: MetadataTag) -> [MetadataTag] {
        guard self.count > 1 else { return self }

        return self.reduce(into: [MetadataTag]()) { result, element in
            if !result.isEmpty { result.append(separator) }
            result.append(element)
        }
    }
}

extension MetadataTag {
    private enum Constants {
        static let separator = ", "
        @SizeDependableValue(2, 3, 3) static var maxGenres: Int

        static let longFormatter: DateComponentsFormatter = {
            let formatter = DateComponentsFormatter()
            formatter.unitsStyle = .abbreviated
            formatter.allowedUnits = [.hour, .minute]
            formatter.zeroFormattingBehavior = [.dropAll]
            return formatter
        }()
        static let shortFormatter: DateComponentsFormatter = {
            let formatter = DateComponentsFormatter()
            formatter.unitsStyle = .abbreviated
            formatter.allowedUnits = [.minute, .second]
            formatter.zeroFormattingBehavior = [.dropAll]
            return formatter
        }()
        static let oneHour: TimeInterval = .init(3_600)
        static let labelSeparator = "|"
    }

    init(genres: [String]?) {
        guard let genres = genres else {
            self = .empty
            return
        }
        let prefixGenres = Array(genres.prefix(Constants.maxGenres))
        guard !prefixGenres.isEmpty else {
            self = .empty
            return
        }

        let text = prefixGenres.joined(separator: Constants.separator)
        self = .text(text.localizedDirection)
    }

    init(releaseYear: Int?) {
        guard let year = releaseYear else {
            self = .empty
            return
        }
        self = .forcing(.englishFont, overTag: .text(String(year)))
    }

    init(rating: String?) {
        guard let rating = rating?.uppercased() else {
            self = .empty
            return
        }
        self = .forcing(.englishFont, overTag: .text(rating))
    }
    
    init(genre: String?) {
        guard let rating = genre?.capitalized else {
            self = .empty
            return
        }
        self = .forcing(.englishFont, overTag: .text(rating))
    }

    init(forLength seconds: Double?) {
        guard let seconds = seconds else {
            self = .empty
            return
        }

        let duration = TimeInterval(seconds)

        guard duration > 0 else {
            self = .empty
            return
        }

        let formatter = duration < Constants.oneHour ? Constants.shortFormatter : Constants.longFormatter
        formatter.setSupportedLanguageLocale()
        guard let text = formatter.string(from: duration) else {
            self = .empty
            return
        }

        self = .length(text.replacedArabicDigitsWithEnglish)
    }

    init(seasons: Int?) {
        guard let seasons = seasons else {
            self = .empty
            return
        }
        let formattedText = "\(seasons) " + (seasons > 1 ? "Season" :
           "Seasons")
        self = .text(formattedText.replacedArabicDigitsWithEnglish)
    }
}

extension MetadataTag {
    var labelString: String? {
        switch self {
        case .separator:
            return Constants.labelSeparator
        case .image, .colorImage, .empty:
            return nil
        case .length(let text):
            return text
        case .text(let text):
            return text
        case .complex(let list):
            return list.map { $0.labelString ?? "" }.joined(separator: Constants.labelSeparator)
        case .forcing(_, let tag):
            return tag.labelString
        }
    }
}

extension String {
    static var englishFont = "englishFont"
}

extension DateComponentsFormatter {
    func setSupportedLanguageLocale() {
        var calendar = Calendar.current
        let languageCode = "En"//SupportedLanguage.current.rawValue
        calendar.locale = Locale(identifier: languageCode)
        self.calendar = calendar
    }
}
