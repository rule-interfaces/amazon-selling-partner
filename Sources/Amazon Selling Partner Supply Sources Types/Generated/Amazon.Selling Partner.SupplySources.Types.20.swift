import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.SupplySources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OperatingHour: Hashable, Sendable, JSON.Coded {
        @Named("startTime")
        public var startTime: String?
        @Named("endTime")
        public var endTime: String?

        public init(startTime: String? = nil, endTime: String? = nil) {
            self.startTime = startTime
            self.endTime = endTime
        }
    }
}
