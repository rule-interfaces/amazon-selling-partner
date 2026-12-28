public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.SellingPartner.VendorOrders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AcknowledgementStatusDetails: Hashable, Sendable, JSON.Coded {
        @Named("acknowledgementDate")
        public var acknowledgementDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("acceptedQuantity")
        public var acceptedQuantity: Amazon.SellingPartner.VendorOrders.ItemQuantity?
        @Named("rejectedQuantity")
        public var rejectedQuantity: Amazon.SellingPartner.VendorOrders.ItemQuantity?

        public init(
            acknowledgementDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            acceptedQuantity: Amazon.SellingPartner.VendorOrders.ItemQuantity? = nil,
            rejectedQuantity: Amazon.SellingPartner.VendorOrders.ItemQuantity? = nil
        ) {
            self.acknowledgementDate = acknowledgementDate
            self.acceptedQuantity = acceptedQuantity
            self.rejectedQuantity = rejectedQuantity
        }
    }
}
