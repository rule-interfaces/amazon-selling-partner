public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.SellingPartner.VendorOrders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderAcknowledgement: Hashable, Sendable, JSON.Coded {
        @Named("purchaseOrderNumber")
        public var purchaseOrderNumber: String
        @Named("sellingParty")
        public var sellingParty: Amazon.SellingPartner.VendorOrders.PartyIdentification
        @Named("acknowledgementDate")
        public var acknowledgementDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var items: [Amazon.SellingPartner.VendorOrders.OrderAcknowledgementItem]

        public init(
            purchaseOrderNumber: String,
            sellingParty: Amazon.SellingPartner.VendorOrders.PartyIdentification,
            acknowledgementDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            items: [Amazon.SellingPartner.VendorOrders.OrderAcknowledgementItem]
        ) {
            self.purchaseOrderNumber = purchaseOrderNumber
            self.sellingParty = sellingParty
            self.acknowledgementDate = acknowledgementDate
            self.items = items
        }
    }
}
