import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Shipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceRate: Hashable, Sendable, JSON.Coded {
        @Named("totalCharge")
        public var totalCharge: Amazon.`Selling Partner`.Shipping.Currency
        @Named("billableWeight")
        public var billableWeight: Amazon.`Selling Partner`.Shipping.Weight
        @Named("serviceType")
        public var serviceType: Amazon.`Selling Partner`.Shipping.ServiceRate.ServiceType
        public var promise: Amazon.`Selling Partner`.Shipping.ShippingPromiseSet

        public init(
            totalCharge: Amazon.`Selling Partner`.Shipping.Currency,
            billableWeight: Amazon.`Selling Partner`.Shipping.Weight,
            serviceType: Amazon.`Selling Partner`.Shipping.ServiceRate.ServiceType,
            promise: Amazon.`Selling Partner`.Shipping.ShippingPromiseSet
        ) {
            self.totalCharge = totalCharge
            self.billableWeight = billableWeight
            self.serviceType = serviceType
            self.promise = promise
        }
    }
}

extension Amazon.`Selling Partner`.Shipping.ServiceRate.ServiceType {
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

extension Amazon.`Selling Partner`.Shipping.ServiceRate {
    public enum ServiceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amazonShippingGround
        case amazonShippingStandard
        case amazonShippingPremium
        case other(String)
    }
}
