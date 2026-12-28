import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemExpense: Hashable, Sendable, JSON.Coded {
        @Named("pointsCost")
        public var pointsCost: Amazon.SellingPartner.Orders.ItemPointsCost?

        public init(pointsCost: Amazon.SellingPartner.Orders.ItemPointsCost? = nil) {
            self.pointsCost = pointsCost
        }
    }
}
