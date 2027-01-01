import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.WarehousingAndDistribution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DistributionIneligibleReason: Hashable, Sendable, JSON.Coded {
        @Named("failureCode")
        public var failureCode: String
        @Named("failureReasons")
        public var failureReasons: [String]
        public var sku: String?

        public init(failureCode: String, failureReasons: [String], sku: String? = nil) {
            self.failureCode = failureCode
            self.failureReasons = failureReasons
            self.sku = sku
        }
    }
}
