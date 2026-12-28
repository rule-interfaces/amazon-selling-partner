public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.SellingPartner.Shipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rate: Hashable, Sendable, JSON.Coded {
        @Named("rateId")
        public var rateId: String?
        @Named("totalCharge")
        public var totalCharge: Amazon.SellingPartner.Shipping.Currency?
        @Named("billedWeight")
        public var billedWeight: Amazon.SellingPartner.Shipping.Weight?
        @Named("expirationTime")
        public var expirationTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("serviceType")
        public var serviceType: Amazon.SellingPartner.Shipping.Rate.ServiceType?
        public var promise: Amazon.SellingPartner.Shipping.ShippingPromiseSet?

        public init(
            rateId: String? = nil,
            totalCharge: Amazon.SellingPartner.Shipping.Currency? = nil,
            billedWeight: Amazon.SellingPartner.Shipping.Weight? = nil,
            expirationTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            serviceType: Amazon.SellingPartner.Shipping.Rate.ServiceType? = nil,
            promise: Amazon.SellingPartner.Shipping.ShippingPromiseSet? = nil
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

extension Amazon.SellingPartner.Shipping.Rate.ServiceType {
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

extension Amazon.SellingPartner.Shipping.Rate {
    public enum ServiceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amazonShippingGround
        case amazonShippingStandard
        case amazonShippingPremium
        case other(String)
    }
}
