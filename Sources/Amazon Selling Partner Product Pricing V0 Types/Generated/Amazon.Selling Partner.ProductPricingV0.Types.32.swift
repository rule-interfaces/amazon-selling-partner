import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricingV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipsFromType: Hashable, Sendable, JSON.Coded {
        @Named("State")
        public var state: String?
        @Named("Country")
        public var country: String?

        public init(state: String? = nil, country: String? = nil) {
            self.state = state
            self.country = country
        }
    }
}
