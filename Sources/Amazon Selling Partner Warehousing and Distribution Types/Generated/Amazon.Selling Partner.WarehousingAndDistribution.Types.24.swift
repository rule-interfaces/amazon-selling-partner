import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.WarehousingAndDistribution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplenishmentOrderReference: Hashable, Sendable, JSON.Coded {
        @Named("orderId")
        public var orderId: String

        public init(orderId: String) {
            self.orderId = orderId
        }
    }
}
