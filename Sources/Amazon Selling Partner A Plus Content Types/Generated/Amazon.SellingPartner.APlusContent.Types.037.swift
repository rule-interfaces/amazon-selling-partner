import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StandardSingleSideImageModule: Hashable, Sendable, JSON.Coded {
        @Named("imagePositionType")
        public var imagePositionType: Amazon.SellingPartner.APlusContent.StandardSingleSideImageModule.ImagePositionType
        public var block: Amazon.SellingPartner.APlusContent.StandardImageTextBlock?

        public init(imagePositionType: Amazon.SellingPartner.APlusContent.StandardSingleSideImageModule.ImagePositionType, block: Amazon.SellingPartner.APlusContent.StandardImageTextBlock? = nil) {
            self.imagePositionType = imagePositionType
            self.block = block
        }
    }
}

extension Amazon.SellingPartner.APlusContent.StandardSingleSideImageModule.ImagePositionType {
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

extension Amazon.SellingPartner.APlusContent.StandardSingleSideImageModule {
    public enum ImagePositionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case left
        case right
        case other(String)
    }
}
