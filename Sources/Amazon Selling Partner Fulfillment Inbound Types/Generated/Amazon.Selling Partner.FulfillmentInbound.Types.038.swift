import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListTransportationOptionsResponse: Hashable, Sendable, JSON.Coded {
        @Named("transportationOptions")
        public var transportationOptions: [Amazon.`Selling Partner`.FulfillmentInbound.TransportationOption]
        public var pagination: Amazon.`Selling Partner`.FulfillmentInbound.Pagination?

        public init(transportationOptions: [Amazon.`Selling Partner`.FulfillmentInbound.TransportationOption], pagination: Amazon.`Selling Partner`.FulfillmentInbound.Pagination? = nil) {
            self.transportationOptions = transportationOptions
            self.pagination = pagination
        }
    }
}
