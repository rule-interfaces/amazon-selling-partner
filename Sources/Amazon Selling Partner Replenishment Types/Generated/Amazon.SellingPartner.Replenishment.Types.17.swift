import Coder_Macros
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Amazon.SellingPartner.Replenishment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListOffersResponseOffer: Hashable, Sendable, JSON.Coded {
        public var sku: String?
        public var asin: String?
        @Named("marketplaceId")
        public var marketplaceId: String?
        public var eligibility: Amazon.SellingPartner.Replenishment.ListOffersResponseOffer.Eligibility?
        @Named("offerProgramConfiguration")
        public var offerProgramConfiguration: Amazon.SellingPartner.Replenishment.OfferProgramConfiguration?
        @Named("programType")
        public var programType: String?
        @Named("vendorCodes")
        public var vendorCodes: [String]?
        public var price: JSON.Decimal?
        @Named("priceCurrencyCode")
        public var priceCurrencyCode: String?
        public var inventory: Int64?
        @Named("stockRisk")
        public var stockRisk: String?
        @Named("deliveriesConditions")
        public var deliveriesConditions: [Amazon.SellingPartner.Replenishment.DeliveriesCondition]?
        public var subscriptions: Int64?
        @Named("fulfillmentNetworkIDType")
        public var fulfillmentNetworkIdType: String?
        @Named("forecastDeliveries")
        public var forecastDeliveries: Amazon.SellingPartner.Replenishment.ForecastDeliveries?

        public init(
            sku: String? = nil,
            asin: String? = nil,
            marketplaceId: String? = nil,
            eligibility: Amazon.SellingPartner.Replenishment.ListOffersResponseOffer.Eligibility? = nil,
            offerProgramConfiguration: Amazon.SellingPartner.Replenishment.OfferProgramConfiguration? = nil,
            programType: String? = nil,
            vendorCodes: [String]? = nil,
            price: JSON.Decimal? = nil,
            priceCurrencyCode: String? = nil,
            inventory: Int64? = nil,
            stockRisk: String? = nil,
            deliveriesConditions: [Amazon.SellingPartner.Replenishment.DeliveriesCondition]? = nil,
            subscriptions: Int64? = nil,
            fulfillmentNetworkIdType: String? = nil,
            forecastDeliveries: Amazon.SellingPartner.Replenishment.ForecastDeliveries? = nil
        ) {
            self.sku = sku
            self.asin = asin
            self.marketplaceId = marketplaceId
            self.eligibility = eligibility
            self.offerProgramConfiguration = offerProgramConfiguration
            self.programType = programType
            self.vendorCodes = vendorCodes
            self.price = price
            self.priceCurrencyCode = priceCurrencyCode
            self.inventory = inventory
            self.stockRisk = stockRisk
            self.deliveriesConditions = deliveriesConditions
            self.subscriptions = subscriptions
            self.fulfillmentNetworkIdType = fulfillmentNetworkIdType
            self.forecastDeliveries = forecastDeliveries
        }
    }
}

extension Amazon.SellingPartner.Replenishment.ListOffersResponseOffer.Eligibility {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ELIGIBLE": .eligible
            case "INELIGIBLE": .ineligible
            case "SUSPENDED": .suspended
            case "REPLENISHMENT_ONLY_ORDERING": .replenishmentOnlyOrdering
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eligible: "ELIGIBLE"
        case .ineligible: "INELIGIBLE"
        case .suspended: "SUSPENDED"
        case .replenishmentOnlyOrdering: "REPLENISHMENT_ONLY_ORDERING"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.Replenishment.ListOffersResponseOffer {
    public enum Eligibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eligible
        case ineligible
        case suspended
        case replenishmentOnlyOrdering
        case other(String)
    }
}
