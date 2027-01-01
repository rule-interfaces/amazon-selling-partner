import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipmentStatusUpdate: Hashable, Sendable, JSON.Coded {
        @Named("purchaseOrderNumber")
        public var purchaseOrderNumber: String
        @Named("sellingParty")
        public var sellingParty: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.PartyIdentification
        @Named("shipFromParty")
        public var shipFromParty: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.PartyIdentification
        @Named("statusUpdateDetails")
        public var statusUpdateDetails: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.StatusUpdateDetails

        @inline(never)
        public init(
            purchaseOrderNumber: String,
            sellingParty: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.PartyIdentification,
            shipFromParty: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.PartyIdentification,
            statusUpdateDetails: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.StatusUpdateDetails
        ) {
            self.purchaseOrderNumber = purchaseOrderNumber
            self.sellingParty = sellingParty
            self.shipFromParty = shipFromParty
            self.statusUpdateDetails = statusUpdateDetails
        }
    }
}
