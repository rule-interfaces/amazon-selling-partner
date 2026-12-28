import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromiseCalculationInputs: Hashable, Sendable, JSON.Coded {
        @Named("transitTime")
        public var transitTime: Amazon.SellingPartner.Orders.TransitTimeInput?

        public init(transitTime: Amazon.SellingPartner.Orders.TransitTimeInput? = nil) {
            self.transitTime = transitTime
        }
    }
}
