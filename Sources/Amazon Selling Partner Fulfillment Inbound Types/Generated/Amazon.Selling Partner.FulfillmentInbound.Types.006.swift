import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListPackingOptionsResponse: Hashable, Sendable, JSON.Coded {
        @Named("packingOptions")
        public var packingOptions: [Amazon.`Selling Partner`.FulfillmentInbound.PackingOption]
        public var pagination: Amazon.`Selling Partner`.FulfillmentInbound.Pagination?

        public init(packingOptions: [Amazon.`Selling Partner`.FulfillmentInbound.PackingOption], pagination: Amazon.`Selling Partner`.FulfillmentInbound.Pagination? = nil) {
            self.packingOptions = packingOptions
            self.pagination = pagination
        }
    }
}
