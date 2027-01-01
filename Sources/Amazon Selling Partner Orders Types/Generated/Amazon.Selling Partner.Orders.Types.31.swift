import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemExpense: Hashable, Sendable, JSON.Coded {
        @Named("pointsCost")
        public var pointsCost: Amazon.`Selling Partner`.Orders.ItemPointsCost?

        public init(pointsCost: Amazon.`Selling Partner`.Orders.ItemPointsCost? = nil) {
            self.pointsCost = pointsCost
        }
    }
}
