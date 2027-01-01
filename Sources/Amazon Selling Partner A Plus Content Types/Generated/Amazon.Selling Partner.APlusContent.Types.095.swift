public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Decorator: Hashable, Sendable, JSON.Coded {
        public var type: Amazon.`Selling Partner`.APlusContent.Decorator.TypeValue?
        public var offset: Int64?
        public var length: Int64?
        public var depth: Int64?

        public init(type: Amazon.`Selling Partner`.APlusContent.Decorator.TypeValue? = nil, offset: Int64? = nil, length: Int64? = nil, depth: Int64? = nil) {
            self.type = type
            self.offset = offset
            self.length = length
            self.depth = depth
        }
    }
}

extension Amazon.`Selling Partner`.APlusContent.Decorator.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LIST_ITEM": .listItem
            case "LIST_ORDERED": .listOrdered
            case "LIST_UNORDERED": .listUnordered
            case "STYLE_BOLD": .styleBold
            case "STYLE_ITALIC": .styleItalic
            case "STYLE_LINEBREAK": .styleLinebreak
            case "STYLE_PARAGRAPH": .styleParagraph
            case "STYLE_UNDERLINE": .styleUnderline
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .listItem: "LIST_ITEM"
        case .listOrdered: "LIST_ORDERED"
        case .listUnordered: "LIST_UNORDERED"
        case .styleBold: "STYLE_BOLD"
        case .styleItalic: "STYLE_ITALIC"
        case .styleLinebreak: "STYLE_LINEBREAK"
        case .styleParagraph: "STYLE_PARAGRAPH"
        case .styleUnderline: "STYLE_UNDERLINE"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.APlusContent.Decorator {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case listItem
        case listOrdered
        case listUnordered
        case styleBold
        case styleItalic
        case styleLinebreak
        case styleParagraph
        case styleUnderline
        case other(String)
    }
}
