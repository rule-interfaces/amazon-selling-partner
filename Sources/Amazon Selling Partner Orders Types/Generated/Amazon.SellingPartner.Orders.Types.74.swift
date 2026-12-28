public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageReading: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var measurement: Amazon.SellingPartner.Orders.UsageMeasurement

        public init(type: String, measurement: Amazon.SellingPartner.Orders.UsageMeasurement) {
            self.type = type
            self.measurement = measurement
        }
    }
}
