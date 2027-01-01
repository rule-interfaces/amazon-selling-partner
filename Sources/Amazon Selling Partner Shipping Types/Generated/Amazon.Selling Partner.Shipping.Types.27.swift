public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.Shipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rate: Hashable, Sendable, JSON.Coded {
        @Named("rateId")
        public var rateId: String?
        @Named("totalCharge")
        public var totalCharge: Amazon.`Selling Partner`.Shipping.Currency?
        @Named("billedWeight")
        public var billedWeight: Amazon.`Selling Partner`.Shipping.Weight?
        @Named("expirationTime")
        public var expirationTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("serviceType")
        public var serviceType: Amazon.`Selling Partner`.Shipping.Rate.ServiceType?
        public var promise: Amazon.`Selling Partner`.Shipping.ShippingPromiseSet?

        public init(
            rateId: String? = nil,
            totalCharge: Amazon.`Selling Partner`.Shipping.Currency? = nil,
            billedWeight: Amazon.`Selling Partner`.Shipping.Weight? = nil,
            expirationTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            serviceType: Amazon.`Selling Partner`.Shipping.Rate.ServiceType? = nil,
            promise: Amazon.`Selling Partner`.Shipping.ShippingPromiseSet? = nil
        ) {
            self.rateId = rateId
            self.totalCharge = totalCharge
            self.billedWeight = billedWeight
            self.expirationTime = expirationTime
            self.serviceType = serviceType
            self.promise = promise
        }
    }
}

extension Amazon.`Selling Partner`.Shipping.Rate.ServiceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Amazon Shipping Ground": .amazonShippingGround
            case "Amazon Shipping Standard": .amazonShippingStandard
            case "Amazon Shipping Premium": .amazonShippingPremium
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .amazonShippingGround: "Amazon Shipping Ground"
        case .amazonShippingStandard: "Amazon Shipping Standard"
        case .amazonShippingPremium: "Amazon Shipping Premium"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.Shipping.Rate {
    public enum ServiceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amazonShippingGround
        case amazonShippingStandard
        case amazonShippingPremium
        case other(String)
    }
}
