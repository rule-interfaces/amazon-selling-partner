public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemProceedsDetailedBreakdown: Hashable, Sendable, JSON.Coded {
        public var subtype: String?
        public var value: Amazon.`Selling Partner`.Orders.Money?

        public init(subtype: String? = nil, value: Amazon.`Selling Partner`.Orders.Money? = nil) {
            self.subtype = subtype
            self.value = value
        }
    }
}
