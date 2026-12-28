import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Shipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetRatesResult: Hashable, Sendable, JSON.Coded {
        @Named("serviceRates")
        public var serviceRates: [Amazon.SellingPartner.Shipping.ServiceRate]

        public init(serviceRates: [Amazon.SellingPartner.Shipping.ServiceRate]) {
            self.serviceRates = serviceRates
        }
    }
}
