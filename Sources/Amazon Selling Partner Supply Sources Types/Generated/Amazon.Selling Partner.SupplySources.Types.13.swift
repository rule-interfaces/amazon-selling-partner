import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.SupplySources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThroughputConfig: Hashable, Sendable, JSON.Coded {
        @Named("throughputUnit")
        public var throughputUnit: String
        @Named("throughputCap")
        public var throughputCap: Amazon.`Selling Partner`.SupplySources.ThroughputCap?

        public init(throughputUnit: String, throughputCap: Amazon.`Selling Partner`.SupplySources.ThroughputCap? = nil) {
            self.throughputUnit = throughputUnit
            self.throughputCap = throughputCap
        }
    }
}
