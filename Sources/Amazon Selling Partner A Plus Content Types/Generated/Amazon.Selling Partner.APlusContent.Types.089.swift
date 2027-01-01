import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TechSpecs: Hashable, Sendable, JSON.Coded {
        @Named("techSpec")
        public var techSpec: Amazon.`Selling Partner`.APlusContent.TechSpec

        public init(techSpec: Amazon.`Selling Partner`.APlusContent.TechSpec) {
            self.techSpec = techSpec
        }
    }
}
