import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorDirectFulfillmentShipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShippingLabelRequest: Hashable, Sendable, JSON.Coded {
        @Named("purchaseOrderNumber")
        public var purchaseOrderNumber: String
        @Named("sellingParty")
        public var sellingParty: Amazon.SellingPartner.VendorDirectFulfillmentShipping.PartyIdentification
        @Named("shipFromParty")
        public var shipFromParty: Amazon.SellingPartner.VendorDirectFulfillmentShipping.PartyIdentification
        public var containers: [Amazon.SellingPartner.VendorDirectFulfillmentShipping.Container]?

        public init(
            purchaseOrderNumber: String,
            sellingParty: Amazon.SellingPartner.VendorDirectFulfillmentShipping.PartyIdentification,
            shipFromParty: Amazon.SellingPartner.VendorDirectFulfillmentShipping.PartyIdentification,
            containers: [Amazon.SellingPartner.VendorDirectFulfillmentShipping.Container]? = nil
        ) {
            self.purchaseOrderNumber = purchaseOrderNumber
            self.sellingParty = sellingParty
            self.shipFromParty = shipFromParty
            self.containers = containers
        }
    }
}
