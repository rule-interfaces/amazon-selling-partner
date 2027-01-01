import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoImageCarouselPanel: Hashable, Sendable, JSON.Coded {
        public var position: Int64
        public var title: Amazon.`Selling Partner`.APlusContent.TextComponent?
        @Named("positionType")
        public var positionType: Amazon.`Selling Partner`.APlusContent.VideoImageCarouselPanel.PositionType?
        public var subheadline: Amazon.`Selling Partner`.APlusContent.TextComponent?
        public var description: Amazon.`Selling Partner`.APlusContent.ParagraphComponent?
        @Named("desktopImage")
        public var desktopImage: Amazon.`Selling Partner`.APlusContent.ImageComponent?
        @Named("mobileImage")
        public var mobileImage: Amazon.`Selling Partner`.APlusContent.ImageComponent?
        public var video: Amazon.`Selling Partner`.APlusContent.VideoComponent?

        public init(
            position: Int64,
            title: Amazon.`Selling Partner`.APlusContent.TextComponent? = nil,
            positionType: Amazon.`Selling Partner`.APlusContent.VideoImageCarouselPanel.PositionType? = nil,
            subheadline: Amazon.`Selling Partner`.APlusContent.TextComponent? = nil,
            description: Amazon.`Selling Partner`.APlusContent.ParagraphComponent? = nil,
            desktopImage: Amazon.`Selling Partner`.APlusContent.ImageComponent? = nil,
            mobileImage: Amazon.`Selling Partner`.APlusContent.ImageComponent? = nil,
            video: Amazon.`Selling Partner`.APlusContent.VideoComponent? = nil
        ) {
            self.position = position
            self.title = title
            self.positionType = positionType
            self.subheadline = subheadline
            self.description = description
            self.desktopImage = desktopImage
            self.mobileImage = mobileImage
            self.video = video
        }
    }
}

extension Amazon.`Selling Partner`.APlusContent.VideoImageCarouselPanel.PositionType {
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

extension Amazon.`Selling Partner`.APlusContent.VideoImageCarouselPanel {
    public enum PositionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case left
        case right
        case other(String)
    }
}
