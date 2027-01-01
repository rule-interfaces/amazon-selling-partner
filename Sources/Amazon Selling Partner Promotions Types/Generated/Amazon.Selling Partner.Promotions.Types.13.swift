import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Promotions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Merchandising: Hashable, Sendable, JSON.Coded {
        @Named("displayOnWebsite")
        public var displayOnWebsite: Amazon.`Selling Partner`.Promotions.Merchandising.DisplayOnWebsite?

        public init(displayOnWebsite: Amazon.`Selling Partner`.Promotions.Merchandising.DisplayOnWebsite? = nil) {
            self.displayOnWebsite = displayOnWebsite
        }
    }
}

extension Amazon.`Selling Partner`.Promotions.Merchandising.DisplayOnWebsite {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALLOWED": .allowed
            case "NOT_ALLOWED": .notAllowed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allowed: "ALLOWED"
        case .notAllowed: "NOT_ALLOWED"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.Promotions.Merchandising {
    public enum DisplayOnWebsite: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowed
        case notAllowed
        case other(String)
    }
}
