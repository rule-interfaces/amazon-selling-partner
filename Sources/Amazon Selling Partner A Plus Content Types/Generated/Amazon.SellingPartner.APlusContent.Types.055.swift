import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PremiumFaqModule: Hashable, Sendable, JSON.Coded {
        public var faqs: [Amazon.SellingPartner.APlusContent.Faqs]
        @Named("colorType")
        public var colorType: Amazon.SellingPartner.APlusContent.PremiumFaqModule.ColorType?

        public init(faqs: [Amazon.SellingPartner.APlusContent.Faqs], colorType: Amazon.SellingPartner.APlusContent.PremiumFaqModule.ColorType? = nil) {
            self.faqs = faqs
            self.colorType = colorType
        }
    }
}

extension Amazon.SellingPartner.APlusContent.PremiumFaqModule.ColorType {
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

extension Amazon.SellingPartner.APlusContent.PremiumFaqModule {
    public enum ColorType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dark
        case light
        case other(String)
    }
}
