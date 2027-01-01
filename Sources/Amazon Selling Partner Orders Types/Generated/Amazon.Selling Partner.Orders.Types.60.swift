import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TradeInCondition: Hashable, Sendable, JSON.Coded {
        @Named("usageReadings")
        public var usageReadings: [Amazon.`Selling Partner`.Orders.UsageReading]?

        public init(usageReadings: [Amazon.`Selling Partner`.Orders.UsageReading]? = nil) {
            self.usageReadings = usageReadings
        }
    }
}
