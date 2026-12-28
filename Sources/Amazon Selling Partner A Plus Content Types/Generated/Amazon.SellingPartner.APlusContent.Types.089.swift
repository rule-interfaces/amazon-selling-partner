import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TechSpecs: Hashable, Sendable, JSON.Coded {
        @Named("techSpec")
        public var techSpec: Amazon.SellingPartner.APlusContent.TechSpec

        public init(techSpec: Amazon.SellingPartner.APlusContent.TechSpec) {
            self.techSpec = techSpec
        }
    }
}
