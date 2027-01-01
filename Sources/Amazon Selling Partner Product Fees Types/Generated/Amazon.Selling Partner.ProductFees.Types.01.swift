import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductFees {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeesEstimateRequest: Hashable, Sendable, JSON.Coded {
        @Named("MarketplaceId")
        public var marketplaceId: String
        @Named("PriceToEstimateFees")
        public var priceToEstimateFees: Amazon.`Selling Partner`.ProductFees.PriceToEstimateFees
        @Named("Identifier")
        public var identifier: String
        @Named("IsAmazonFulfilled")
        public var isAmazonFulfilled: Bool?
        @Named("OptionalFulfillmentProgram")
        public var optionalFulfillmentProgram: Amazon.`Selling Partner`.ProductFees.FeesEstimateRequest.OptionalFulfillmentProgram?

        public init(
            marketplaceId: String,
            priceToEstimateFees: Amazon.`Selling Partner`.ProductFees.PriceToEstimateFees,
            identifier: String,
            isAmazonFulfilled: Bool? = nil,
            optionalFulfillmentProgram: Amazon.`Selling Partner`.ProductFees.FeesEstimateRequest.OptionalFulfillmentProgram? = nil
        ) {
            self.marketplaceId = marketplaceId
            self.priceToEstimateFees = priceToEstimateFees
            self.identifier = identifier
            self.isAmazonFulfilled = isAmazonFulfilled
            self.optionalFulfillmentProgram = optionalFulfillmentProgram
        }
    }
}

extension Amazon.`Selling Partner`.ProductFees.FeesEstimateRequest.OptionalFulfillmentProgram {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FBA_CORE": .fbaCore
            case "FBA_SNL": .fbaSnl
            case "FBA_EFN": .fbaEfn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fbaCore: "FBA_CORE"
        case .fbaSnl: "FBA_SNL"
        case .fbaEfn: "FBA_EFN"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ProductFees.FeesEstimateRequest {
    public enum OptionalFulfillmentProgram: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fbaCore
        case fbaSnl
        case fbaEfn
        case other(String)
    }
}
