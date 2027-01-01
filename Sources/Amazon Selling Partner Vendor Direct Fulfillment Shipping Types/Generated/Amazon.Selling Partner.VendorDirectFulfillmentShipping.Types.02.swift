import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShippingLabelRequest: Hashable, Sendable, JSON.Coded {
        @Named("purchaseOrderNumber")
        public var purchaseOrderNumber: String
        @Named("sellingParty")
        public var sellingParty: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.PartyIdentification
        @Named("shipFromParty")
        public var shipFromParty: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.PartyIdentification
        public var containers: [Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Container]?

        public init(
            purchaseOrderNumber: String,
            sellingParty: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.PartyIdentification,
            shipFromParty: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.PartyIdentification,
            containers: [Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Container]? = nil
        ) {
            self.purchaseOrderNumber = purchaseOrderNumber
            self.sellingParty = sellingParty
            self.shipFromParty = shipFromParty
            self.containers = containers
        }
    }
}
