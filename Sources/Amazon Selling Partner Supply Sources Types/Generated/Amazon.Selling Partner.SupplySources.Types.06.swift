import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.SupplySources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SupplySourceConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("operationalConfiguration")
        public var operationalConfiguration: Amazon.`Selling Partner`.SupplySources.OperationalConfiguration?
        public var timezone: String?

        public init(operationalConfiguration: Amazon.`Selling Partner`.SupplySources.OperationalConfiguration? = nil, timezone: String? = nil) {
            self.operationalConfiguration = operationalConfiguration
            self.timezone = timezone
        }
    }
}
