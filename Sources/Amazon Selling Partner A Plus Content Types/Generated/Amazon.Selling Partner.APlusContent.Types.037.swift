import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StandardSingleSideImageModule: Hashable, Sendable, JSON.Coded {
        @Named("imagePositionType")
        public var imagePositionType: Amazon.`Selling Partner`.APlusContent.StandardSingleSideImageModule.ImagePositionType
        public var block: Amazon.`Selling Partner`.APlusContent.StandardImageTextBlock?

        public init(
            imagePositionType: Amazon.`Selling Partner`.APlusContent.StandardSingleSideImageModule.ImagePositionType,
            block: Amazon.`Selling Partner`.APlusContent.StandardImageTextBlock? = nil
        ) {
            self.imagePositionType = imagePositionType
            self.block = block
        }
    }
}

extension Amazon.`Selling Partner`.APlusContent.StandardSingleSideImageModule.ImagePositionType {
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

extension Amazon.`Selling Partner`.APlusContent.StandardSingleSideImageModule {
    public enum ImagePositionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case left
        case right
        case other(String)
    }
}
