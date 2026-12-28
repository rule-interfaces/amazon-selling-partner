import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PremiumFullBackgroundTextModule: Hashable, Sendable, JSON.Coded {
        @Named("positionType")
        public var positionType: Amazon.SellingPartner.APlusContent.PremiumFullBackgroundTextModule.PositionType
        @Named("colorType")
        public var colorType: Amazon.SellingPartner.APlusContent.PremiumFullBackgroundTextModule.ColorType
        @Named("desktopImage")
        public var desktopImage: Amazon.SellingPartner.APlusContent.ImageComponent
        @Named("mobileImage")
        public var mobileImage: Amazon.SellingPartner.APlusContent.ImageComponent
        public var subheadline: Amazon.SellingPartner.APlusContent.TextComponent?
        public var headline: Amazon.SellingPartner.APlusContent.TextComponent?
        public var description: Amazon.SellingPartner.APlusContent.ParagraphComponent?

        public init(
            positionType: Amazon.SellingPartner.APlusContent.PremiumFullBackgroundTextModule.PositionType,
            colorType: Amazon.SellingPartner.APlusContent.PremiumFullBackgroundTextModule.ColorType,
            desktopImage: Amazon.SellingPartner.APlusContent.ImageComponent,
            mobileImage: Amazon.SellingPartner.APlusContent.ImageComponent,
            subheadline: Amazon.SellingPartner.APlusContent.TextComponent? = nil,
            headline: Amazon.SellingPartner.APlusContent.TextComponent? = nil,
            description: Amazon.SellingPartner.APlusContent.ParagraphComponent? = nil
        ) {
            self.positionType = positionType
            self.colorType = colorType
            self.desktopImage = desktopImage
            self.mobileImage = mobileImage
            self.subheadline = subheadline
            self.headline = headline
            self.description = description
        }
    }
}

extension Amazon.SellingPartner.APlusContent.PremiumFullBackgroundTextModule.PositionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LEFT": .left
            case "RIGHT": .right
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .left: "LEFT"
        case .right: "RIGHT"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.APlusContent.PremiumFullBackgroundTextModule.ColorType {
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

extension Amazon.SellingPartner.APlusContent.PremiumFullBackgroundTextModule {
    public enum PositionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case left
        case right
        case other(String)
    }
}

extension Amazon.SellingPartner.APlusContent.PremiumFullBackgroundTextModule {
    public enum ColorType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dark
        case light
        case other(String)
    }
}
