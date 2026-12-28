import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.SupplySources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SupplySourceConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("operationalConfiguration")
        public var operationalConfiguration: Amazon.SellingPartner.SupplySources.OperationalConfiguration?
        public var timezone: String?

        public init(operationalConfiguration: Amazon.SellingPartner.SupplySources.OperationalConfiguration? = nil, timezone: String? = nil) {
            self.operationalConfiguration = operationalConfiguration
            self.timezone = timezone
        }
    }
}
