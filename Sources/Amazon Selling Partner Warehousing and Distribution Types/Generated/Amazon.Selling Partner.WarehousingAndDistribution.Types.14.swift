import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.WarehousingAndDistribution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutboundListing: Hashable, Sendable, JSON.Coded {
        @Named("nextToken")
        public var nextToken: String?
        @Named("outboundOrders")
        public var outboundOrders: [Amazon.`Selling Partner`.WarehousingAndDistribution.OutboundOrder]?

        public init(nextToken: String? = nil, outboundOrders: [Amazon.`Selling Partner`.WarehousingAndDistribution.OutboundOrder]? = nil) {
            self.nextToken = nextToken
            self.outboundOrders = outboundOrders
        }
    }
}
