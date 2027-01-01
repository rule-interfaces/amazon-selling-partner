import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Tokens {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateRestrictedDataTokenResponse: Hashable, Sendable, JSON.Coded {
        @Named("restrictedDataToken")
        public var restrictedDataToken: String?
        @Named("expiresIn")
        public var expiresIn: Int64?

        public init(restrictedDataToken: String? = nil, expiresIn: Int64? = nil) {
            self.restrictedDataToken = restrictedDataToken
            self.expiresIn = expiresIn
        }
    }
}
