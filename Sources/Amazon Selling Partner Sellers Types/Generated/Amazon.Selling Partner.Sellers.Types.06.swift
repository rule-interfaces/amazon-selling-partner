import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Sellers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Marketplace: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        @Named("countryCode")
        public var countryCode: String
        @Named("domainName")
        public var domainName: String
        @Named("defaultCurrencyCode")
        public var defaultCurrencyCode: String?
        @Named("defaultLanguageCode")
        public var defaultLanguageCode: String?

        public init(id: String, name: String, countryCode: String, domainName: String, defaultCurrencyCode: String? = nil, defaultLanguageCode: String? = nil) {
            self.id = id
            self.name = name
            self.countryCode = countryCode
            self.domainName = domainName
            self.defaultCurrencyCode = defaultCurrencyCode
            self.defaultLanguageCode = defaultLanguageCode
        }
    }
}
