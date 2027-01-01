import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInboundV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvalidSKU: Hashable, Sendable, JSON.Coded {
        @Named("SellerSKU")
        public var sellerSku: String?
        @Named("ErrorReason")
        public var errorReason: Amazon.`Selling Partner`.FulfillmentInboundV0.InvalidSKU.ErrorReason?

        public init(sellerSku: String? = nil, errorReason: Amazon.`Selling Partner`.FulfillmentInboundV0.InvalidSKU.ErrorReason? = nil) {
            self.sellerSku = sellerSku
            self.errorReason = errorReason
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentInboundV0.InvalidSKU.ErrorReason {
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

extension Amazon.`Selling Partner`.FulfillmentInboundV0.InvalidSKU {
    public enum ErrorReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case doesNotExist
        case invalidAsin
        case other(String)
    }
}
