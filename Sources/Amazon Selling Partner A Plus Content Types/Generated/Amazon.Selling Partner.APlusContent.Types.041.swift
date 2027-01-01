import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PremiumImageTextModule: Hashable, Sendable, JSON.Coded {
        @Named("positionType")
        public var positionType: Amazon.`Selling Partner`.APlusContent.PremiumImageTextModule.PositionType
        public var headline: Amazon.`Selling Partner`.APlusContent.TextComponent
        public var image: Amazon.`Selling Partner`.APlusContent.ImageComponent
        public var subheadline: Amazon.`Selling Partner`.APlusContent.TextComponent?
        @Named("bodyText")
        public var bodyText: Amazon.`Selling Partner`.APlusContent.ParagraphComponent?

        public init(
            positionType: Amazon.`Selling Partner`.APlusContent.PremiumImageTextModule.PositionType,
            headline: Amazon.`Selling Partner`.APlusContent.TextComponent,
            image: Amazon.`Selling Partner`.APlusContent.ImageComponent,
            subheadline: Amazon.`Selling Partner`.APlusContent.TextComponent? = nil,
            bodyText: Amazon.`Selling Partner`.APlusContent.ParagraphComponent? = nil
        ) {
            self.positionType = positionType
            self.headline = headline
            self.image = image
            self.subheadline = subheadline
            self.bodyText = bodyText
        }
    }
}

extension Amazon.`Selling Partner`.APlusContent.PremiumImageTextModule.PositionType {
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

extension Amazon.`Selling Partner`.APlusContent.PremiumImageTextModule {
    public enum PositionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case left
        case right
        case other(String)
    }
}
