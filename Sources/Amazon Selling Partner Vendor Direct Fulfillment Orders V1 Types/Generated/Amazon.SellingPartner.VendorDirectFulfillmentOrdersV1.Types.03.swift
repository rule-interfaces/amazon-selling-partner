public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderAcknowledgementItem: Hashable, Sendable, JSON.Coded {
        @Named("purchaseOrderNumber")
        public var purchaseOrderNumber: String
        @Named("vendorOrderNumber")
        public var vendorOrderNumber: String
        @Named("acknowledgementDate")
        public var acknowledgementDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("acknowledgementStatus")
        public var acknowledgementStatus: Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.AcknowledgementStatus
        @Named("sellingParty")
        public var sellingParty: Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.PartyIdentification
        @Named("shipFromParty")
        public var shipFromParty: Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.PartyIdentification
        @Named("itemAcknowledgements")
        public var itemAcknowledgements: [Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.OrderItemAcknowledgement]

        @inline(never)
        public init(
            purchaseOrderNumber: String,
            vendorOrderNumber: String,
            acknowledgementDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            acknowledgementStatus: Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.AcknowledgementStatus,
            sellingParty: Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.PartyIdentification,
            shipFromParty: Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.PartyIdentification,
            itemAcknowledgements: [Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.OrderItemAcknowledgement]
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
