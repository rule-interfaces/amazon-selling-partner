import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PremiumImageTextModule: Hashable, Sendable, JSON.Coded {
        @Named("positionType")
        public var positionType: Amazon.SellingPartner.APlusContent.PremiumImageTextModule.PositionType
        public var headline: Amazon.SellingPartner.APlusContent.TextComponent
        public var image: Amazon.SellingPartner.APlusContent.ImageComponent
        public var subheadline: Amazon.SellingPartner.APlusContent.TextComponent?
        @Named("bodyText")
        public var bodyText: Amazon.SellingPartner.APlusContent.ParagraphComponent?

        public init(
            positionType: Amazon.SellingPartner.APlusContent.PremiumImageTextModule.PositionType,
            headline: Amazon.SellingPartner.APlusContent.TextComponent,
            image: Amazon.SellingPartner.APlusContent.ImageComponent,
            subheadline: Amazon.SellingPartner.APlusContent.TextComponent? = nil,
            bodyText: Amazon.SellingPartner.APlusContent.ParagraphComponent? = nil
        ) {
            self.positionType = positionType
            self.headline = headline
            self.image = image
            self.subheadline = subheadline
            self.bodyText = bodyText
        }
    }
}

extension Amazon.SellingPartner.APlusContent.PremiumImageTextModule.PositionType {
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

extension Amazon.SellingPartner.APlusContent.PremiumImageTextModule {
    public enum PositionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case left
        case right
        case other(String)
    }
}
