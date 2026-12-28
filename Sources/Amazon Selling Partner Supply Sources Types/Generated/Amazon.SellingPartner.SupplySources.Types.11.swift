import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.SupplySources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServicesCapability: Hashable, Sendable, JSON.Coded {
        @Named("isSupported")
        public var isSupported: Bool?
        @Named("operationalConfiguration")
        public var operationalConfiguration: Amazon.SellingPartner.SupplySources.OperationalConfiguration?

        public init(isSupported: Bool? = nil, operationalConfiguration: Amazon.SellingPartner.SupplySources.OperationalConfiguration? = nil) {
            self.isSupported = isSupported
            self.operationalConfiguration = operationalConfiguration
        }
    }
}
