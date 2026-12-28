import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.WarehousingAndDistribution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutboundListing: Hashable, Sendable, JSON.Coded {
        @Named("nextToken")
        public var nextToken: String?
        @Named("outboundOrders")
        public var outboundOrders: [Amazon.SellingPartner.WarehousingAndDistribution.OutboundOrder]?

        public init(nextToken: String? = nil, outboundOrders: [Amazon.SellingPartner.WarehousingAndDistribution.OutboundOrder]? = nil) {
            self.nextToken = nextToken
            self.outboundOrders = outboundOrders
        }
    }
}
