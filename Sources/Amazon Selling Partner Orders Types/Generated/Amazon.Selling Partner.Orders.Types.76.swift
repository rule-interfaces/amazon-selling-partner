import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeWindow: Hashable, Sendable, JSON.Coded {
        @Named("startTime")
        public var startTime: Amazon.`Selling Partner`.Orders.HourMinute?
        @Named("endTime")
        public var endTime: Amazon.`Selling Partner`.Orders.HourMinute?

        public init(startTime: Amazon.`Selling Partner`.Orders.HourMinute? = nil, endTime: Amazon.`Selling Partner`.Orders.HourMinute? = nil) {
            self.startTime = startTime
            self.endTime = endTime
        }
    }
}
