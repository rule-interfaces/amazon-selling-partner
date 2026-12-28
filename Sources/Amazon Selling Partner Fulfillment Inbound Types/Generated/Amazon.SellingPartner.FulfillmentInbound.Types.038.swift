import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListTransportationOptionsResponse: Hashable, Sendable, JSON.Coded {
        @Named("transportationOptions")
        public var transportationOptions: [Amazon.SellingPartner.FulfillmentInbound.TransportationOption]
        public var pagination: Amazon.SellingPartner.FulfillmentInbound.Pagination?

        public init(transportationOptions: [Amazon.SellingPartner.FulfillmentInbound.TransportationOption], pagination: Amazon.SellingPartner.FulfillmentInbound.Pagination? = nil) {
            self.transportationOptions = transportationOptions
            self.pagination = pagination
        }
    }
}
