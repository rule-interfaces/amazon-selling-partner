public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.SupplySources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SupplySourceCapabilities: Hashable, Sendable, JSON.Coded {
        public var outbound: Amazon.`Selling Partner`.SupplySources.OutboundCapability?
        public var services: Amazon.`Selling Partner`.SupplySources.ServicesCapability?

        @inline(never)
        public init(outbound: Amazon.`Selling Partner`.SupplySources.OutboundCapability? = nil, services: Amazon.`Selling Partner`.SupplySources.ServicesCapability? = nil) {
            self.outbound = outbound
            self.services = services
        }
    }
}
