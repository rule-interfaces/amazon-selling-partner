import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PremiumFaqModule: Hashable, Sendable, JSON.Coded {
        public var faqs: [Amazon.`Selling Partner`.APlusContent.Faqs]
        @Named("colorType")
        public var colorType: Amazon.`Selling Partner`.APlusContent.PremiumFaqModule.ColorType?

        public init(faqs: [Amazon.`Selling Partner`.APlusContent.Faqs], colorType: Amazon.`Selling Partner`.APlusContent.PremiumFaqModule.ColorType? = nil) {
            self.faqs = faqs
            self.colorType = colorType
        }
    }
}

extension Amazon.`Selling Partner`.APlusContent.PremiumFaqModule.ColorType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DARK": .dark
            case "LIGHT": .light
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dark: "DARK"
        case .light: "LIGHT"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.APlusContent.PremiumFaqModule {
    public enum ColorType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dark
        case light
        case other(String)
    }
}
