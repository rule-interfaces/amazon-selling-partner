public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderList: Hashable, Sendable, JSON.Coded {
        public var pagination: Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.Pagination?
        public var orders: [Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.Order]?

        public init(pagination: Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.Pagination? = nil, orders: [Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.Order]? = nil) {
            self.pagination = pagination
            self.orders = orders
        }
    }
}
