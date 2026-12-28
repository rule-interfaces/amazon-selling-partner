import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TradeInCondition: Hashable, Sendable, JSON.Coded {
        @Named("usageReadings")
        public var usageReadings: [Amazon.SellingPartner.Orders.UsageReading]?

        public init(usageReadings: [Amazon.SellingPartner.Orders.UsageReading]? = nil) {
            self.usageReadings = usageReadings
        }
    }
}
