public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderProceedsBreakdown: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var subtotal: Amazon.SellingPartner.Orders.Money
        public var status: String?

        public init(type: String, subtotal: Amazon.SellingPartner.Orders.Money, status: String? = nil) {
            self.type = type
            self.subtotal = subtotal
            self.status = status
        }
    }
}
