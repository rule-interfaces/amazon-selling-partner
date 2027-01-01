import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Services {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RangeSlotCapacity: Hashable, Sendable, JSON.Coded {
        @Named("resourceId")
        public var resourceId: String?
        public var capacities: [Amazon.`Selling Partner`.Services.RangeCapacity]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(resourceId: String? = nil, capacities: [Amazon.`Selling Partner`.Services.RangeCapacity]? = nil, nextPageToken: String? = nil) {
            self.resourceId = resourceId
            self.capacities = capacities
            self.nextPageToken = nextPageToken
        }
    }
}
