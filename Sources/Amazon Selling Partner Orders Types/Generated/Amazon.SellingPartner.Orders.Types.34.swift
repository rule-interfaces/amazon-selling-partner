import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemFulfillment: Hashable, Sendable, JSON.Coded {
        @Named("quantityFulfilled")
        public var quantityFulfilled: Int64?
        @Named("quantityUnfulfilled")
        public var quantityUnfulfilled: Int64?
        public var picking: Amazon.SellingPartner.Orders.ItemPicking?
        public var packing: Amazon.SellingPartner.Orders.ItemPacking?
        public var shipping: Amazon.SellingPartner.Orders.ItemShipping?

        public init(
            quantityFulfilled: Int64? = nil,
            quantityUnfulfilled: Int64? = nil,
            picking: Amazon.SellingPartner.Orders.ItemPicking? = nil,
            packing: Amazon.SellingPartner.Orders.ItemPacking? = nil,
            shipping: Amazon.SellingPartner.Orders.ItemShipping? = nil
        ) {
            self.quantityFulfilled = quantityFulfilled
            self.quantityUnfulfilled = quantityUnfulfilled
            self.picking = picking
            self.packing = packing
            self.shipping = shipping
        }
    }
}
