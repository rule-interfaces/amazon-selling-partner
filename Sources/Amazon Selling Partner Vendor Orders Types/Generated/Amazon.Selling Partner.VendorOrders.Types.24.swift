public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorOrders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderedQuantityDetails: Hashable, Sendable, JSON.Coded {
        @Named("updatedDate")
        public var updatedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("orderedQuantity")
        public var orderedQuantity: Amazon.`Selling Partner`.VendorOrders.ItemQuantity?
        @Named("cancelledQuantity")
        public var cancelledQuantity: Amazon.`Selling Partner`.VendorOrders.ItemQuantity?

        public init(
            updatedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            orderedQuantity: Amazon.`Selling Partner`.VendorOrders.ItemQuantity? = nil,
            cancelledQuantity: Amazon.`Selling Partner`.VendorOrders.ItemQuantity? = nil
        ) {
            self.updatedDate = updatedDate
            self.orderedQuantity = orderedQuantity
            self.cancelledQuantity = cancelledQuantity
        }
    }
}
