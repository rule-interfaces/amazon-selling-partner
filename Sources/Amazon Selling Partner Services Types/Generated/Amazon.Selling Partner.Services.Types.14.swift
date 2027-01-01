import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Services {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FixedSlotCapacity: Hashable, Sendable, JSON.Coded {
        @Named("resourceId")
        public var resourceId: String?
        @Named("slotDuration")
        public var slotDuration: Int32?
        public var capacities: [Amazon.`Selling Partner`.Services.FixedSlot]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(resourceId: String? = nil, slotDuration: Int32? = nil, capacities: [Amazon.`Selling Partner`.Services.FixedSlot]? = nil, nextPageToken: String? = nil) {
            self.resourceId = resourceId
            self.slotDuration = slotDuration
            self.capacities = capacities
            self.nextPageToken = nextPageToken
        }
    }
}
