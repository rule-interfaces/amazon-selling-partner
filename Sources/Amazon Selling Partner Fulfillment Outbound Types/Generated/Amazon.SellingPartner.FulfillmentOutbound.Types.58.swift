import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipmentItem: Hashable, Sendable, JSON.Coded {
        @Named("productIdentifier")
        public var productIdentifier: Amazon.SellingPartner.FulfillmentOutbound.ProductIdentifier
        @Named("lineItemId")
        public var lineItemId: String
        public var amount: Amazon.SellingPartner.FulfillmentOutbound.Amount
        @Named("packageId")
        public var packageId: String?
        @Named("unitIdentifiers")
        public var unitIdentifiers: [String: [String]]?
        @Named("shipmentItemId")
        public var shipmentItemId: String?

        public init(
            productIdentifier: Amazon.SellingPartner.FulfillmentOutbound.ProductIdentifier,
            lineItemId: String,
            amount: Amazon.SellingPartner.FulfillmentOutbound.Amount,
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
