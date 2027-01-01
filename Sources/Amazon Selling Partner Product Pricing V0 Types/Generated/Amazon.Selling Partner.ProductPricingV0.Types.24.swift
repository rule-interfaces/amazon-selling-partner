import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricingV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OfferCountType: Hashable, Sendable, JSON.Coded {
        public var condition: String?
        @Named("fulfillmentChannel")
        public var fulfillmentChannel: Amazon.`Selling Partner`.ProductPricingV0.OfferCountType.FulfillmentChannel?
        @Named("OfferCount")
        public var offerCount: Int32?

        public init(condition: String? = nil, fulfillmentChannel: Amazon.`Selling Partner`.ProductPricingV0.OfferCountType.FulfillmentChannel? = nil, offerCount: Int32? = nil) {
            self.condition = condition
            self.fulfillmentChannel = fulfillmentChannel
            self.offerCount = offerCount
        }
    }
}

extension Amazon.`Selling Partner`.ProductPricingV0.OfferCountType.FulfillmentChannel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Amazon": .amazon
            case "Merchant": .merchant
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .amazon: "Amazon"
        case .merchant: "Merchant"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ProductPricingV0.OfferCountType {
    public enum FulfillmentChannel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amazon
        case merchant
        case other(String)
    }
}
