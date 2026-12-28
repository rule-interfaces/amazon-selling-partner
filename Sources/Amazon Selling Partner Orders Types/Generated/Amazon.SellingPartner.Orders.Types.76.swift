import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeWindow: Hashable, Sendable, JSON.Coded {
        @Named("startTime")
        public var startTime: Amazon.SellingPartner.Orders.HourMinute?
        @Named("endTime")
        public var endTime: Amazon.SellingPartner.Orders.HourMinute?

        public init(startTime: Amazon.SellingPartner.Orders.HourMinute? = nil, endTime: Amazon.SellingPartner.Orders.HourMinute? = nil) {
            self.startTime = startTime
            self.endTime = endTime
        }
    }
}
