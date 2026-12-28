import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorOrders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderListStatus: Hashable, Sendable, JSON.Coded {
        public var pagination: Amazon.SellingPartner.VendorOrders.Pagination?
        @Named("ordersStatus")
        public var ordersStatus: [Amazon.SellingPartner.VendorOrders.OrderStatus]?

        public init(pagination: Amazon.SellingPartner.VendorOrders.Pagination? = nil, ordersStatus: [Amazon.SellingPartner.VendorOrders.OrderStatus]? = nil) {
            self.pagination = pagination
            self.ordersStatus = ordersStatus
        }
    }
}
