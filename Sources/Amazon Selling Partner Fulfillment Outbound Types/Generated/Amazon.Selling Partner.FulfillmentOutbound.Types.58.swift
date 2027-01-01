import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipmentItem: Hashable, Sendable, JSON.Coded {
        @Named("productIdentifier")
        public var productIdentifier: Amazon.`Selling Partner`.FulfillmentOutbound.ProductIdentifier
        @Named("lineItemId")
        public var lineItemId: String
        public var amount: Amazon.`Selling Partner`.FulfillmentOutbound.Amount
        @Named("packageId")
        public var packageId: String?
        @Named("unitIdentifiers")
        public var unitIdentifiers: [String: [String]]?
        @Named("shipmentItemId")
        public var shipmentItemId: String?

        public init(
            productIdentifier: Amazon.`Selling Partner`.FulfillmentOutbound.ProductIdentifier,
            lineItemId: String,
            amount: Amazon.`Selling Partner`.FulfillmentOutbound.Amount,
            packageId: String? = nil,
            unitIdentifiers: [String: [String]]? = nil,
            shipmentItemId: String? = nil
        ) {
            self.productIdentifier = productIdentifier
            self.lineItemId = lineItemId
            self.amount = amount
            self.packageId = packageId
            self.unitIdentifiers = unitIdentifiers
            self.shipmentItemId = shipmentItemId
        }
    }
}
