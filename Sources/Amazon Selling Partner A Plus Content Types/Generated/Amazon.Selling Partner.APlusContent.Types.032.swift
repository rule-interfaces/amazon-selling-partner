import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StandardImageTextOverlayModule: Hashable, Sendable, JSON.Coded {
        @Named("overlayColorType")
        public var overlayColorType: Amazon.`Selling Partner`.APlusContent.StandardImageTextOverlayModule.OverlayColorType
        public var block: Amazon.`Selling Partner`.APlusContent.StandardImageTextBlock?

        public init(
            overlayColorType: Amazon.`Selling Partner`.APlusContent.StandardImageTextOverlayModule.OverlayColorType,
            block: Amazon.`Selling Partner`.APlusContent.StandardImageTextBlock? = nil
        ) {
            self.overlayColorType = overlayColorType
            self.block = block
        }
    }
}

extension Amazon.`Selling Partner`.APlusContent.StandardImageTextOverlayModule.OverlayColorType {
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

extension Amazon.`Selling Partner`.APlusContent.StandardImageTextOverlayModule {
    public enum OverlayColorType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dark
        case light
        case other(String)
    }
}
