import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoImageCarouselPanel: Hashable, Sendable, JSON.Coded {
        public var position: Int64
        public var title: Amazon.SellingPartner.APlusContent.TextComponent?
        @Named("positionType")
        public var positionType: Amazon.SellingPartner.APlusContent.VideoImageCarouselPanel.PositionType?
        public var subheadline: Amazon.SellingPartner.APlusContent.TextComponent?
        public var description: Amazon.SellingPartner.APlusContent.ParagraphComponent?
        @Named("desktopImage")
        public var desktopImage: Amazon.SellingPartner.APlusContent.ImageComponent?
        @Named("mobileImage")
        public var mobileImage: Amazon.SellingPartner.APlusContent.ImageComponent?
        public var video: Amazon.SellingPartner.APlusContent.VideoComponent?

        public init(
            position: Int64,
            title: Amazon.SellingPartner.APlusContent.TextComponent? = nil,
            positionType: Amazon.SellingPartner.APlusContent.VideoImageCarouselPanel.PositionType? = nil,
            subheadline: Amazon.SellingPartner.APlusContent.TextComponent? = nil,
            description: Amazon.SellingPartner.APlusContent.ParagraphComponent? = nil,
            desktopImage: Amazon.SellingPartner.APlusContent.ImageComponent? = nil,
            mobileImage: Amazon.SellingPartner.APlusContent.ImageComponent? = nil,
            video: Amazon.SellingPartner.APlusContent.VideoComponent? = nil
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

extension Amazon.SellingPartner.APlusContent.VideoImageCarouselPanel.PositionType {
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

extension Amazon.SellingPartner.APlusContent.VideoImageCarouselPanel {
    public enum PositionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case left
        case right
        case other(String)
    }
}
