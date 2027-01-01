public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorShipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PurchaseOrders: Hashable, Sendable, JSON.Coded {
        @Named("purchaseOrderNumber")
        public var purchaseOrderNumber: String?
        @Named("purchaseOrderDate")
        public var purchaseOrderDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("shipWindow")
        public var shipWindow: String?
        public var items: [Amazon.`Selling Partner`.VendorShipments.PurchaseOrderItems]?

        public init(
            purchaseOrderNumber: String? = nil,
            purchaseOrderDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            shipWindow: String? = nil,
            items: [Amazon.`Selling Partner`.VendorShipments.PurchaseOrderItems]? = nil
        ) {
            self.purchaseOrderNumber = purchaseOrderNumber
            self.purchaseOrderDate = purchaseOrderDate
            self.shipWindow = shipWindow
            self.items = items
        }
    }
}
