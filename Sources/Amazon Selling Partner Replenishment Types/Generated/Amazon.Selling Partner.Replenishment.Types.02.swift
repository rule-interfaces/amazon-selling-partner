import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Replenishment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSellingPartnerMetricsRequestFilters: Hashable, Sendable, JSON.Coded {
        public var asins: [String]?
        public var skus: [String]?
        @Named("fulfillmentChannelTypes")
        public var fulfillmentChannelTypes: [Amazon.`Selling Partner`.Replenishment.GetSellingPartnerMetricsRequestFilters.FulfillmentChannelTypes]?
        @Named("brandNames")
        public var brandNames: [String]?
        @Named("productGroups")
        public var productGroups: [String]?

        public init(
            asins: [String]? = nil,
            skus: [String]? = nil,
            fulfillmentChannelTypes: [Amazon.`Selling Partner`.Replenishment.GetSellingPartnerMetricsRequestFilters.FulfillmentChannelTypes]? = nil,
            brandNames: [String]? = nil,
            productGroups: [String]? = nil
        ) {
            self.asins = asins
            self.skus = skus
            self.fulfillmentChannelTypes = fulfillmentChannelTypes
            self.brandNames = brandNames
            self.productGroups = productGroups
        }
    }
}

extension Amazon.`Selling Partner`.Replenishment.GetSellingPartnerMetricsRequestFilters.FulfillmentChannelTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AMAZON": .amazon
            case "MERCHANT": .merchant
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .amazon: "AMAZON"
        case .merchant: "MERCHANT"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.Replenishment.GetSellingPartnerMetricsRequestFilters {
    public enum FulfillmentChannelTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amazon
        case merchant
        case other(String)
    }
}
