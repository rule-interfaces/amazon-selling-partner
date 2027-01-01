public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentOrders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderAcknowledgementItem: Hashable, Sendable, JSON.Coded {
        @Named("purchaseOrderNumber")
        public var purchaseOrderNumber: String
        @Named("vendorOrderNumber")
        public var vendorOrderNumber: String
        @Named("acknowledgementDate")
        public var acknowledgementDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("acknowledgementStatus")
        public var acknowledgementStatus: Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.AcknowledgementStatus
        @Named("sellingParty")
        public var sellingParty: Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.PartyIdentification
        @Named("shipFromParty")
        public var shipFromParty: Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.PartyIdentification
        @Named("itemAcknowledgements")
        public var itemAcknowledgements: [Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.OrderItemAcknowledgement]

        @inline(never)
        public init(
            purchaseOrderNumber: String,
            vendorOrderNumber: String,
            acknowledgementDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            acknowledgementStatus: Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.AcknowledgementStatus,
            sellingParty: Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.PartyIdentification,
            shipFromParty: Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.PartyIdentification,
            itemAcknowledgements: [Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.OrderItemAcknowledgement]
        ) {
            self.purchaseOrderNumber = purchaseOrderNumber
            self.vendorOrderNumber = vendorOrderNumber
            self.acknowledgementDate = acknowledgementDate
            self.acknowledgementStatus = acknowledgementStatus
            self.sellingParty = sellingParty
            self.shipFromParty = shipFromParty
            self.itemAcknowledgements = itemAcknowledgements
        }
    }
}
