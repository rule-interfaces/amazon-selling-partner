import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.NotificationContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PricingHealthOfferCount: Hashable, Sendable, JSON.Coded {
        public var condition: String
        @Named("fulfillmentType")
        public var fulfillmentType: Amazon.`Selling Partner`.NotificationContents.PricingHealthOfferCount.FulfillmentType
        @Named("offerCount")
        public var offerCount: Int64

        public init(condition: String, fulfillmentType: Amazon.`Selling Partner`.NotificationContents.PricingHealthOfferCount.FulfillmentType, offerCount: Int64) {
            self.condition = condition
            self.fulfillmentType = fulfillmentType
            self.offerCount = offerCount
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.PricingHealthOfferCount.FulfillmentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AFN": .afn
            case "MFN": .mfn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .afn: "AFN"
        case .mfn: "MFN"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.PricingHealthOfferCount {
    public enum FulfillmentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case afn
        case mfn
        case other(String)
    }
}
