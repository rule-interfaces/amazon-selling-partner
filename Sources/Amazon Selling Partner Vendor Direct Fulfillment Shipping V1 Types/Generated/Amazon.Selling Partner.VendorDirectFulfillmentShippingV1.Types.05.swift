import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipmentConfirmation: Hashable, Sendable, JSON.Coded {
        @Named("purchaseOrderNumber")
        public var purchaseOrderNumber: String
        @Named("shipmentDetails")
        public var shipmentDetails: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.ShipmentDetails
        @Named("sellingParty")
        public var sellingParty: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.PartyIdentification
        @Named("shipFromParty")
        public var shipFromParty: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.PartyIdentification
        public var items: [Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Item]
        public var containers: [Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Container]?

        public init(
            purchaseOrderNumber: String,
            shipmentDetails: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.ShipmentDetails,
            sellingParty: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.PartyIdentification,
            shipFromParty: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.PartyIdentification,
            items: [Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Item],
            containers: [Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Container]? = nil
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
