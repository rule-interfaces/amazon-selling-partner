import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorDirectFulfillmentShippingV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipmentConfirmation: Hashable, Sendable, JSON.Coded {
        @Named("purchaseOrderNumber")
        public var purchaseOrderNumber: String
        @Named("shipmentDetails")
        public var shipmentDetails: Amazon.SellingPartner.VendorDirectFulfillmentShippingV1.ShipmentDetails
        @Named("sellingParty")
        public var sellingParty: Amazon.SellingPartner.VendorDirectFulfillmentShippingV1.PartyIdentification
        @Named("shipFromParty")
        public var shipFromParty: Amazon.SellingPartner.VendorDirectFulfillmentShippingV1.PartyIdentification
        public var items: [Amazon.SellingPartner.VendorDirectFulfillmentShippingV1.Item]
        public var containers: [Amazon.SellingPartner.VendorDirectFulfillmentShippingV1.Container]?

        public init(
            purchaseOrderNumber: String,
            shipmentDetails: Amazon.SellingPartner.VendorDirectFulfillmentShippingV1.ShipmentDetails,
            sellingParty: Amazon.SellingPartner.VendorDirectFulfillmentShippingV1.PartyIdentification,
            shipFromParty: Amazon.SellingPartner.VendorDirectFulfillmentShippingV1.PartyIdentification,
            items: [Amazon.SellingPartner.VendorDirectFulfillmentShippingV1.Item],
            containers: [Amazon.SellingPartner.VendorDirectFulfillmentShippingV1.Container]? = nil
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
