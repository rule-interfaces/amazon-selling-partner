import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.OrdersV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreferredDeliveryTime: Hashable, Sendable, JSON.Coded {
        @Named("BusinessHours")
        public var businessHours: [Amazon.`Selling Partner`.OrdersV0.BusinessHours]?
        @Named("ExceptionDates")
        public var exceptionDates: [Amazon.`Selling Partner`.OrdersV0.ExceptionDates]?

        public init(businessHours: [Amazon.`Selling Partner`.OrdersV0.BusinessHours]? = nil, exceptionDates: [Amazon.`Selling Partner`.OrdersV0.ExceptionDates]? = nil) {
            self.businessHours = businessHours
            self.exceptionDates = exceptionDates
        }
    }
}
