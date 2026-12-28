public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.SupplySources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SupplySourceCapabilities: Hashable, Sendable, JSON.Coded {
        public var outbound: Amazon.SellingPartner.SupplySources.OutboundCapability?
        public var services: Amazon.SellingPartner.SupplySources.ServicesCapability?

        @inline(never)
        public init(outbound: Amazon.SellingPartner.SupplySources.OutboundCapability? = nil, services: Amazon.SellingPartner.SupplySources.ServicesCapability? = nil) {
            self.outbound = outbound
            self.services = services
        }
    }
}
