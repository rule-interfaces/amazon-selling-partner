import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Shipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AcceptedRate: Hashable, Sendable, JSON.Coded {
        @Named("totalCharge")
        public var totalCharge: Amazon.SellingPartner.Shipping.Currency?
        @Named("billedWeight")
        public var billedWeight: Amazon.SellingPartner.Shipping.Weight?
        @Named("serviceType")
        public var serviceType: Amazon.SellingPartner.Shipping.AcceptedRate.ServiceType?
        public var promise: Amazon.SellingPartner.Shipping.ShippingPromiseSet?

        public init(
            totalCharge: Amazon.SellingPartner.Shipping.Currency? = nil,
            billedWeight: Amazon.SellingPartner.Shipping.Weight? = nil,
            serviceType: Amazon.SellingPartner.Shipping.AcceptedRate.ServiceType? = nil,
            promise: Amazon.SellingPartner.Shipping.ShippingPromiseSet? = nil
        ) {
            self.totalCharge = totalCharge
            self.billedWeight = billedWeight
            self.serviceType = serviceType
            self.promise = promise
        }
    }
}

extension Amazon.SellingPartner.Shipping.AcceptedRate.ServiceType {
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

extension Amazon.SellingPartner.Shipping.AcceptedRate {
    public enum ServiceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amazonShippingGround
        case amazonShippingStandard
        case amazonShippingPremium
        case other(String)
    }
}
