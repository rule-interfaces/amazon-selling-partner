public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HourMinute: Hashable, Sendable, JSON.Coded {
        public var hour: Int64?
        public var minute: Int64?

        public init(hour: Int64? = nil, minute: Int64? = nil) {
            self.hour = hour
            self.minute = minute
        }
    }
}
