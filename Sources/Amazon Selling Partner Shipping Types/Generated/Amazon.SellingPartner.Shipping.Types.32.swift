import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Shipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceRate: Hashable, Sendable, JSON.Coded {
        @Named("totalCharge")
        public var totalCharge: Amazon.SellingPartner.Shipping.Currency
        @Named("billableWeight")
        public var billableWeight: Amazon.SellingPartner.Shipping.Weight
        @Named("serviceType")
        public var serviceType: Amazon.SellingPartner.Shipping.ServiceRate.ServiceType
        public var promise: Amazon.SellingPartner.Shipping.ShippingPromiseSet

        public init(
            totalCharge: Amazon.SellingPartner.Shipping.Currency,
            billableWeight: Amazon.SellingPartner.Shipping.Weight,
            serviceType: Amazon.SellingPartner.Shipping.ServiceRate.ServiceType,
            promise: Amazon.SellingPartner.Shipping.ShippingPromiseSet
        ) {
            self.totalCharge = totalCharge
            self.billableWeight = billableWeight
            self.serviceType = serviceType
            self.promise = promise
        }
    }
}

extension Amazon.SellingPartner.Shipping.ServiceRate.ServiceType {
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

extension Amazon.SellingPartner.Shipping.ServiceRate {
    public enum ServiceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amazonShippingGround
        case amazonShippingStandard
        case amazonShippingPremium
        case other(String)
    }
}
