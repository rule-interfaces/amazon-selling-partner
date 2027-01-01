import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlacementOptionSummary: Hashable, Sendable, JSON.Coded {
        @Named("placementOptionId")
        public var placementOptionId: String
        public var status: String

        public init(placementOptionId: String, status: String) {
            self.placementOptionId = placementOptionId
            self.status = status
        }
    }
}
