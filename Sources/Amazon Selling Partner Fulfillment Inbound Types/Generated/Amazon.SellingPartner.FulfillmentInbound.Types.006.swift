import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListPackingOptionsResponse: Hashable, Sendable, JSON.Coded {
        @Named("packingOptions")
        public var packingOptions: [Amazon.SellingPartner.FulfillmentInbound.PackingOption]
        public var pagination: Amazon.SellingPartner.FulfillmentInbound.Pagination?

        public init(packingOptions: [Amazon.SellingPartner.FulfillmentInbound.PackingOption], pagination: Amazon.SellingPartner.FulfillmentInbound.Pagination? = nil) {
            self.packingOptions = packingOptions
            self.pagination = pagination
        }
    }
}
