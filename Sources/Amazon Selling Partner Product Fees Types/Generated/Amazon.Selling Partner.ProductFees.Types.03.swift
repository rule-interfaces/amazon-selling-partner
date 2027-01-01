import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductFees {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeesEstimateByIdRequest: Hashable, Sendable, JSON.Coded {
        @Named("IdType")
        public var idType: Amazon.`Selling Partner`.ProductFees.FeesEstimateByIdRequest.IdType
        @Named("IdValue")
        public var idValue: String
        @Named("FeesEstimateRequest")
        public var feesEstimateRequest: Amazon.`Selling Partner`.ProductFees.FeesEstimateRequest?

        public init(
            idType: Amazon.`Selling Partner`.ProductFees.FeesEstimateByIdRequest.IdType,
            idValue: String,
            feesEstimateRequest: Amazon.`Selling Partner`.ProductFees.FeesEstimateRequest? = nil
        ) {
            self.idType = idType
            self.idValue = idValue
            self.feesEstimateRequest = feesEstimateRequest
        }
    }
}

extension Amazon.`Selling Partner`.ProductFees.FeesEstimateByIdRequest.IdType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ASIN": .asin
            case "SellerSKU": .sellerSku
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asin: "ASIN"
        case .sellerSku: "SellerSKU"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ProductFees.FeesEstimateByIdRequest {
    public enum IdType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asin
        case sellerSku
        case other(String)
    }
}
