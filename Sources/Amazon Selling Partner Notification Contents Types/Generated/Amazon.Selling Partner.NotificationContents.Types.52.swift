import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.NotificationContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PricingHealthMerchantOffer: Hashable, Sendable, JSON.Coded {
        public var condition: String
        @Named("fulfillmentType")
        public var fulfillmentType: Amazon.`Selling Partner`.NotificationContents.PricingHealthMerchantOffer.FulfillmentType
        @Named("landedPrice")
        public var landedPrice: Amazon.`Selling Partner`.NotificationContents.PricingHealthLandedPrice
        @Named("listingPrice")
        public var listingPrice: Amazon.`Selling Partner`.NotificationContents.PricingHealthListingPrice
        public var shipping: Amazon.`Selling Partner`.NotificationContents.PricingHealthShipping
        public var points: Amazon.`Selling Partner`.NotificationContents.PricingHealthPoints?

        public init(
            condition: String,
            fulfillmentType: Amazon.`Selling Partner`.NotificationContents.PricingHealthMerchantOffer.FulfillmentType,
            landedPrice: Amazon.`Selling Partner`.NotificationContents.PricingHealthLandedPrice,
            listingPrice: Amazon.`Selling Partner`.NotificationContents.PricingHealthListingPrice,
            shipping: Amazon.`Selling Partner`.NotificationContents.PricingHealthShipping,
            points: Amazon.`Selling Partner`.NotificationContents.PricingHealthPoints? = nil
        ) {
            self.condition = condition
            self.fulfillmentType = fulfillmentType
            self.landedPrice = landedPrice
            self.listingPrice = listingPrice
            self.shipping = shipping
            self.points = points
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.PricingHealthMerchantOffer.FulfillmentType {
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

extension Amazon.`Selling Partner`.NotificationContents.PricingHealthMerchantOffer {
    public enum FulfillmentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case afn
        case mfn
        case other(String)
    }
}
