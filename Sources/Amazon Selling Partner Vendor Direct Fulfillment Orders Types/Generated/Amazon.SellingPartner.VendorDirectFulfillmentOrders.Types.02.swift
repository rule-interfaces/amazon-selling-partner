import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorDirectFulfillmentOrders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Order: Hashable, Sendable, JSON.Coded {
        @Named("purchaseOrderNumber")
        public var purchaseOrderNumber: String
        @Named("orderDetails")
        public var orderDetails: Amazon.SellingPartner.VendorDirectFulfillmentOrders.OrderDetails?

        @inline(never)
        public init(purchaseOrderNumber: String, orderDetails: Amazon.SellingPartner.VendorDirectFulfillmentOrders.OrderDetails? = nil) {
            self.purchaseOrderNumber = purchaseOrderNumber
            self.orderDetails = orderDetails
        }
    }
}
