import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipmentConfirmation: Hashable, Sendable, JSON.Coded {
        @Named("purchaseOrderNumber")
        public var purchaseOrderNumber: String
        @Named("shipmentDetails")
        public var shipmentDetails: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.ShipmentDetails
        @Named("sellingParty")
        public var sellingParty: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.PartyIdentification
        @Named("shipFromParty")
        public var shipFromParty: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.PartyIdentification
        public var items: [Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Item]
        public var containers: [Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Container]?

        public init(
            purchaseOrderNumber: String,
            shipmentDetails: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.ShipmentDetails,
            sellingParty: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.PartyIdentification,
            shipFromParty: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.PartyIdentification,
            items: [Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Item],
            containers: [Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Container]? = nil
        ) {
            self.purchaseOrderNumber = purchaseOrderNumber
            self.shipmentDetails = shipmentDetails
            self.sellingParty = sellingParty
            self.shipFromParty = shipFromParty
            self.items = items
            self.containers = containers
        }
    }
}
