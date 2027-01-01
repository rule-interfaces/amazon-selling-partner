import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListPlacementOptionsResponse: Hashable, Sendable, JSON.Coded {
        @Named("placementOptions")
        public var placementOptions: [Amazon.`Selling Partner`.FulfillmentInbound.PlacementOption]
        public var pagination: Amazon.`Selling Partner`.FulfillmentInbound.Pagination?

        public init(placementOptions: [Amazon.`Selling Partner`.FulfillmentInbound.PlacementOption], pagination: Amazon.`Selling Partner`.FulfillmentInbound.Pagination? = nil) {
            self.placementOptions = placementOptions
            self.pagination = pagination
        }
    }
}
