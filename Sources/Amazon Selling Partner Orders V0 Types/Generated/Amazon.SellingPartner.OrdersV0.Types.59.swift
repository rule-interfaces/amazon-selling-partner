import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.OrdersV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenInterval: Hashable, Sendable, JSON.Coded {
        @Named("StartTime")
        public var startTime: Amazon.SellingPartner.OrdersV0.OpenTimeInterval?
        @Named("EndTime")
        public var endTime: Amazon.SellingPartner.OrdersV0.OpenTimeInterval?

        public init(startTime: Amazon.SellingPartner.OrdersV0.OpenTimeInterval? = nil, endTime: Amazon.SellingPartner.OrdersV0.OpenTimeInterval? = nil) {
            self.startTime = startTime
            self.endTime = endTime
        }
    }
}
