import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Replenishment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListOfferMetricsRequestFilters: Hashable, Sendable, JSON.Coded {
        @Named("timeInterval")
        public var timeInterval: Amazon.`Selling Partner`.Replenishment.TimeInterval
        @Named("timePeriodType")
        public var timePeriodType: Amazon.`Selling Partner`.Replenishment.ListOfferMetricsRequestFilters.TimePeriodType
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("programTypes")
        public var programTypes: [String]
        @Named("aggregationFrequency")
        public var aggregationFrequency: Amazon.`Selling Partner`.Replenishment.ListOfferMetricsRequestFilters.AggregationFrequency?
        public var asins: [String]?
        public var skus: [String]?
        @Named("fulfillmentChannelTypes")
        public var fulfillmentChannelTypes: [Amazon.`Selling Partner`.Replenishment.ListOfferMetricsRequestFilters.FulfillmentChannelTypes]?
        @Named("brandNames")
        public var brandNames: [String]?
        @Named("productGroups")
        public var productGroups: [String]?

        public init(
            timeInterval: Amazon.`Selling Partner`.Replenishment.TimeInterval,
            timePeriodType: Amazon.`Selling Partner`.Replenishment.ListOfferMetricsRequestFilters.TimePeriodType,
            marketplaceId: String,
            programTypes: [String],
            aggregationFrequency: Amazon.`Selling Partner`.Replenishment.ListOfferMetricsRequestFilters.AggregationFrequency? = nil,
            asins: [String]? = nil,
            skus: [String]? = nil,
            fulfillmentChannelTypes: [Amazon.`Selling Partner`.Replenishment.ListOfferMetricsRequestFilters.FulfillmentChannelTypes]? = nil,
            brandNames: [String]? = nil,
            productGroups: [String]? = nil
        ) {
            self.timeInterval = timeInterval
            self.timePeriodType = timePeriodType
            self.marketplaceId = marketplaceId
            self.programTypes = programTypes
            self.aggregationFrequency = aggregationFrequency
            self.asins = asins
            self.skus = skus
            self.fulfillmentChannelTypes = fulfillmentChannelTypes
            self.brandNames = brandNames
            self.productGroups = productGroups
        }
    }
}

extension Amazon.`Selling Partner`.Replenishment.ListOfferMetricsRequestFilters.AggregationFrequency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DAY": .day
            case "WEEK": .week
            case "MONTH": .month
            case "QUARTER": .quarter
            case "YEAR": .year
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .day: "DAY"
        case .week: "WEEK"
        case .month: "MONTH"
        case .quarter: "QUARTER"
        case .year: "YEAR"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.Replenishment.ListOfferMetricsRequestFilters.TimePeriodType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PERFORMANCE": .performance
            case "FORECAST": .forecast
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .performance: "PERFORMANCE"
        case .forecast: "FORECAST"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.Replenishment.ListOfferMetricsRequestFilters.FulfillmentChannelTypes {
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

extension Amazon.`Selling Partner`.Replenishment.ListOfferMetricsRequestFilters {
    public enum AggregationFrequency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case day
        case week
        case month
        case quarter
        case year
        case other(String)
    }
}

extension Amazon.`Selling Partner`.Replenishment.ListOfferMetricsRequestFilters {
    public enum TimePeriodType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case performance
        case forecast
        case other(String)
    }
}

extension Amazon.`Selling Partner`.Replenishment.ListOfferMetricsRequestFilters {
    public enum FulfillmentChannelTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amazon
        case merchant
        case other(String)
    }
}
