import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.OrdersV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenTimeInterval: Hashable, Sendable, JSON.Coded {
        @Named("Hour")
        public var hour: Int64?
        @Named("Minute")
        public var minute: Int64?

        public init(hour: Int64? = nil, minute: Int64? = nil) {
            self.hour = hour
            self.minute = minute
        }
    }
}
