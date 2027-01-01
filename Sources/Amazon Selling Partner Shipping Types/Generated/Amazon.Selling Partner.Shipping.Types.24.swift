import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Shipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetRatesResult: Hashable, Sendable, JSON.Coded {
        @Named("serviceRates")
        public var serviceRates: [Amazon.`Selling Partner`.Shipping.ServiceRate]

        public init(serviceRates: [Amazon.`Selling Partner`.Shipping.ServiceRate]) {
            self.serviceRates = serviceRates
        }
    }
}
