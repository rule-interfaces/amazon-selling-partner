import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PremiumVideoTextModule: Hashable, Sendable, JSON.Coded {
        @Named("positionType")
        public var positionType: Amazon.`Selling Partner`.APlusContent.PremiumVideoTextModule.PositionType
        public var headline: Amazon.`Selling Partner`.APlusContent.TextComponent
        public var video: Amazon.`Selling Partner`.APlusContent.VideoComponent
        public var title: Amazon.`Selling Partner`.APlusContent.TextComponent?
        public var description: Amazon.`Selling Partner`.APlusContent.ParagraphComponent?

        public init(
            positionType: Amazon.`Selling Partner`.APlusContent.PremiumVideoTextModule.PositionType,
            headline: Amazon.`Selling Partner`.APlusContent.TextComponent,
            video: Amazon.`Selling Partner`.APlusContent.VideoComponent,
            title: Amazon.`Selling Partner`.APlusContent.TextComponent? = nil,
            description: Amazon.`Selling Partner`.APlusContent.ParagraphComponent? = nil
        ) {
            self.positionType = positionType
            self.headline = headline
            self.video = video
            self.title = title
            self.description = description
        }
    }
}

extension Amazon.`Selling Partner`.APlusContent.PremiumVideoTextModule.PositionType {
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

extension Amazon.`Selling Partner`.APlusContent.PremiumVideoTextModule {
    public enum PositionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case left
        case right
        case other(String)
    }
}
