import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AmazonFacility: Hashable, Sendable, JSON.Coded {
        @Named("facilityId")
        public var facilityId: String
        public var address: Amazon.`Selling Partner`.FulfillmentOutbound.Address?

        public init(facilityId: String, address: Amazon.`Selling Partner`.FulfillmentOutbound.Address? = nil) {
            self.facilityId = facilityId
            self.address = address
        }
    }
}
