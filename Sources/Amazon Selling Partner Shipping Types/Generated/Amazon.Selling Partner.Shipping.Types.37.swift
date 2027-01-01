import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Shipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Location: Hashable, Sendable, JSON.Coded {
        @Named("stateOrRegion")
        public var stateOrRegion: String?
        public var city: String?
        @Named("countryCode")
        public var countryCode: String?
        @Named("postalCode")
        public var postalCode: String?

        public init(stateOrRegion: String? = nil, city: String? = nil, countryCode: String? = nil, postalCode: String? = nil) {
            self.stateOrRegion = stateOrRegion
            self.city = city
            self.countryCode = countryCode
            self.postalCode = postalCode
        }
    }
}
