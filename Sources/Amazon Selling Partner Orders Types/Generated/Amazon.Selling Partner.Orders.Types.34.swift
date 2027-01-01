import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemFulfillment: Hashable, Sendable, JSON.Coded {
        @Named("quantityFulfilled")
        public var quantityFulfilled: Int64?
        @Named("quantityUnfulfilled")
        public var quantityUnfulfilled: Int64?
        public var picking: Amazon.`Selling Partner`.Orders.ItemPicking?
        public var packing: Amazon.`Selling Partner`.Orders.ItemPacking?
        public var shipping: Amazon.`Selling Partner`.Orders.ItemShipping?

        public init(
            quantityFulfilled: Int64? = nil,
            quantityUnfulfilled: Int64? = nil,
            picking: Amazon.`Selling Partner`.Orders.ItemPicking? = nil,
            packing: Amazon.`Selling Partner`.Orders.ItemPacking? = nil,
            shipping: Amazon.`Selling Partner`.Orders.ItemShipping? = nil
        ) {
            self.quantityFulfilled = quantityFulfilled
            self.quantityUnfulfilled = quantityUnfulfilled
            self.picking = picking
            self.packing = packing
            self.shipping = shipping
        }
    }
}
