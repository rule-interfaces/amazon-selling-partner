import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListPlacementOptionsResponse: Hashable, Sendable, JSON.Coded {
        @Named("placementOptions")
        public var placementOptions: [Amazon.SellingPartner.FulfillmentInbound.PlacementOption]
        public var pagination: Amazon.SellingPartner.FulfillmentInbound.Pagination?

        public init(placementOptions: [Amazon.SellingPartner.FulfillmentInbound.PlacementOption], pagination: Amazon.SellingPartner.FulfillmentInbound.Pagination? = nil) {
            self.placementOptions = placementOptions
            self.pagination = pagination
        }
    }
}
