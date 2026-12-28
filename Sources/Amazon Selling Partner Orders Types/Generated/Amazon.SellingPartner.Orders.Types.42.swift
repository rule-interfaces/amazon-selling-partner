import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreferredDeliveryTime: Hashable, Sendable, JSON.Coded {
        @Named("businessHours")
        public var businessHours: [Amazon.SellingPartner.Orders.BusinessHour]?
        @Named("exceptionDates")
        public var exceptionDates: [Amazon.SellingPartner.Orders.ExceptionDate]?

        public init(businessHours: [Amazon.SellingPartner.Orders.BusinessHour]? = nil, exceptionDates: [Amazon.SellingPartner.Orders.ExceptionDate]? = nil) {
            self.businessHours = businessHours
            self.exceptionDates = exceptionDates
        }
    }
}
