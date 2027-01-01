import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreferredDeliveryTime: Hashable, Sendable, JSON.Coded {
        @Named("businessHours")
        public var businessHours: [Amazon.`Selling Partner`.Orders.BusinessHour]?
        @Named("exceptionDates")
        public var exceptionDates: [Amazon.`Selling Partner`.Orders.ExceptionDate]?

        public init(businessHours: [Amazon.`Selling Partner`.Orders.BusinessHour]? = nil, exceptionDates: [Amazon.`Selling Partner`.Orders.ExceptionDate]? = nil) {
            self.businessHours = businessHours
            self.exceptionDates = exceptionDates
        }
    }
}
