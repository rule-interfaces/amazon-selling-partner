public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemProceedsDetailedBreakdown: Hashable, Sendable, JSON.Coded {
        public var subtype: String?
        public var value: Amazon.SellingPartner.Orders.Money?

        public init(subtype: String? = nil, value: Amazon.SellingPartner.Orders.Money? = nil) {
            self.subtype = subtype
            self.value = value
        }
    }
}
