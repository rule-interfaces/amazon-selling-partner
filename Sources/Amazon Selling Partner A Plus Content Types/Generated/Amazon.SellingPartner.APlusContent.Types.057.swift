import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PremiumVideoTextModule: Hashable, Sendable, JSON.Coded {
        @Named("positionType")
        public var positionType: Amazon.SellingPartner.APlusContent.PremiumVideoTextModule.PositionType
        public var headline: Amazon.SellingPartner.APlusContent.TextComponent
        public var video: Amazon.SellingPartner.APlusContent.VideoComponent
        public var title: Amazon.SellingPartner.APlusContent.TextComponent?
        public var description: Amazon.SellingPartner.APlusContent.ParagraphComponent?

        public init(
            positionType: Amazon.SellingPartner.APlusContent.PremiumVideoTextModule.PositionType,
            headline: Amazon.SellingPartner.APlusContent.TextComponent,
            video: Amazon.SellingPartner.APlusContent.VideoComponent,
            title: Amazon.SellingPartner.APlusContent.TextComponent? = nil,
            description: Amazon.SellingPartner.APlusContent.ParagraphComponent? = nil
        ) {
            self.positionType = positionType
            self.headline = headline
            self.video = video
            self.title = title
            self.description = description
        }
    }
}

extension Amazon.SellingPartner.APlusContent.PremiumVideoTextModule.PositionType {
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

extension Amazon.SellingPartner.APlusContent.PremiumVideoTextModule {
    public enum PositionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case left
        case right
        case other(String)
    }
}
