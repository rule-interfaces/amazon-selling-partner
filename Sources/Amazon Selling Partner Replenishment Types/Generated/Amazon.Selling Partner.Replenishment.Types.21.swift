import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Replenishment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ForecastDeliveries: Hashable, Sendable, JSON.Coded {
        @Named("next15DaysDeliveries")
        public var next15DaysDeliveries: Int64?
        @Named("next30DaysDeliveries")
        public var next30DaysDeliveries: Int64?
        @Named("next60DaysDeliveries")
        public var next60DaysDeliveries: Int64?
        @Named("next90DaysDeliveries")
        public var next90DaysDeliveries: Int64?

        public init(next15DaysDeliveries: Int64? = nil, next30DaysDeliveries: Int64? = nil, next60DaysDeliveries: Int64? = nil, next90DaysDeliveries: Int64? = nil) {
            self.next15DaysDeliveries = next15DaysDeliveries
            self.next30DaysDeliveries = next30DaysDeliveries
            self.next60DaysDeliveries = next60DaysDeliveries
            self.next90DaysDeliveries = next90DaysDeliveries
        }
    }
}
