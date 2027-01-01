import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CODSettings: Hashable, Sendable, JSON.Coded {
        @Named("isCodRequired")
        public var isCodRequired: Bool
        @Named("codCharge")
        public var codCharge: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Money?
        @Named("codChargeTax")
        public var codChargeTax: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Money?
        @Named("shippingCharge")
        public var shippingCharge: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Money?
        @Named("shippingChargeTax")
        public var shippingChargeTax: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Money?

        public init(
            isCodRequired: Bool,
            codCharge: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Money? = nil,
            codChargeTax: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Money? = nil,
            shippingCharge: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Money? = nil,
            shippingChargeTax: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Money? = nil
        ) {
            self.isCodRequired = isCodRequired
            self.codCharge = codCharge
            self.codChargeTax = codChargeTax
            self.shippingCharge = shippingCharge
            self.shippingChargeTax = shippingChargeTax
        }
    }
}
