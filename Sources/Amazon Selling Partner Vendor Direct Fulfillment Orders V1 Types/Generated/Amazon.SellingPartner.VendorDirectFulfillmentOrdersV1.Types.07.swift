import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Order: Hashable, Sendable, JSON.Coded {
        @Named("purchaseOrderNumber")
        public var purchaseOrderNumber: String
        @Named("orderDetails")
        public var orderDetails: Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.OrderDetails?

        @inline(never)
        public init(purchaseOrderNumber: String, orderDetails: Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.OrderDetails? = nil) {
            self.purchaseOrderNumber = purchaseOrderNumber
            self.orderDetails = orderDetails
        }
    }
}
