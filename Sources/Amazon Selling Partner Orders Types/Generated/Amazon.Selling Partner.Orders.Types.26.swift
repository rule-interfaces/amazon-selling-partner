import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromiseCalculationInputs: Hashable, Sendable, JSON.Coded {
        @Named("transitTime")
        public var transitTime: Amazon.`Selling Partner`.Orders.TransitTimeInput?

        public init(transitTime: Amazon.`Selling Partner`.Orders.TransitTimeInput? = nil) {
            self.transitTime = transitTime
        }
    }
}
