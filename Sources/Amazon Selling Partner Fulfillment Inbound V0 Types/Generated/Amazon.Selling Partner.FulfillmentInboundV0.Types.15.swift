import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInboundV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvalidASIN: Hashable, Sendable, JSON.Coded {
        @Named("ASIN")
        public var asin: String?
        @Named("ErrorReason")
        public var errorReason: Amazon.`Selling Partner`.FulfillmentInboundV0.InvalidASIN.ErrorReason?

        public init(asin: String? = nil, errorReason: Amazon.`Selling Partner`.FulfillmentInboundV0.InvalidASIN.ErrorReason? = nil) {
            self.asin = asin
            self.errorReason = errorReason
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentInboundV0.InvalidASIN.ErrorReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DoesNotExist": .doesNotExist
            case "InvalidASIN": .invalidAsin
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .doesNotExist: "DoesNotExist"
        case .invalidAsin: "InvalidASIN"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentInboundV0.InvalidASIN {
    public enum ErrorReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case doesNotExist
        case invalidAsin
        case other(String)
    }
}
