import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorDirectFulfillmentShipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipmentConfirmation: Hashable, Sendable, JSON.Coded {
        @Named("purchaseOrderNumber")
        public var purchaseOrderNumber: String
        @Named("shipmentDetails")
        public var shipmentDetails: Amazon.SellingPartner.VendorDirectFulfillmentShipping.ShipmentDetails
        @Named("sellingParty")
        public var sellingParty: Amazon.SellingPartner.VendorDirectFulfillmentShipping.PartyIdentification
        @Named("shipFromParty")
        public var shipFromParty: Amazon.SellingPartner.VendorDirectFulfillmentShipping.PartyIdentification
        public var items: [Amazon.SellingPartner.VendorDirectFulfillmentShipping.Item]
        public var containers: [Amazon.SellingPartner.VendorDirectFulfillmentShipping.Container]?

        public init(
            purchaseOrderNumber: String,
            shipmentDetails: Amazon.SellingPartner.VendorDirectFulfillmentShipping.ShipmentDetails,
            sellingParty: Amazon.SellingPartner.VendorDirectFulfillmentShipping.PartyIdentification,
            shipFromParty: Amazon.SellingPartner.VendorDirectFulfillmentShipping.PartyIdentification,
            items: [Amazon.SellingPartner.VendorDirectFulfillmentShipping.Item],
            containers: [Amazon.SellingPartner.VendorDirectFulfillmentShipping.Container]? = nil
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
