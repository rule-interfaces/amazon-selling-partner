import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PremiumFullBackgroundTextModule: Hashable, Sendable, JSON.Coded {
        @Named("positionType")
        public var positionType: Amazon.`Selling Partner`.APlusContent.PremiumFullBackgroundTextModule.PositionType
        @Named("colorType")
        public var colorType: Amazon.`Selling Partner`.APlusContent.PremiumFullBackgroundTextModule.ColorType
        @Named("desktopImage")
        public var desktopImage: Amazon.`Selling Partner`.APlusContent.ImageComponent
        @Named("mobileImage")
        public var mobileImage: Amazon.`Selling Partner`.APlusContent.ImageComponent
        public var subheadline: Amazon.`Selling Partner`.APlusContent.TextComponent?
        public var headline: Amazon.`Selling Partner`.APlusContent.TextComponent?
        public var description: Amazon.`Selling Partner`.APlusContent.ParagraphComponent?

        public init(
            positionType: Amazon.`Selling Partner`.APlusContent.PremiumFullBackgroundTextModule.PositionType,
            colorType: Amazon.`Selling Partner`.APlusContent.PremiumFullBackgroundTextModule.ColorType,
            desktopImage: Amazon.`Selling Partner`.APlusContent.ImageComponent,
            mobileImage: Amazon.`Selling Partner`.APlusContent.ImageComponent,
            subheadline: Amazon.`Selling Partner`.APlusContent.TextComponent? = nil,
            headline: Amazon.`Selling Partner`.APlusContent.TextComponent? = nil,
            description: Amazon.`Selling Partner`.APlusContent.ParagraphComponent? = nil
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

extension Amazon.`Selling Partner`.APlusContent.PremiumFullBackgroundTextModule.PositionType {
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

extension Amazon.`Selling Partner`.APlusContent.PremiumFullBackgroundTextModule.ColorType {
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

extension Amazon.`Selling Partner`.APlusContent.PremiumFullBackgroundTextModule {
    public enum PositionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case left
        case right
        case other(String)
    }
}

extension Amazon.`Selling Partner`.APlusContent.PremiumFullBackgroundTextModule {
    public enum ColorType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dark
        case light
        case other(String)
    }
}
