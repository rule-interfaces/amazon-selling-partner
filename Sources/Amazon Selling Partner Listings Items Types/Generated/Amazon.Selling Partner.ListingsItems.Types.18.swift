import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ListingsItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Audience: Hashable, Sendable, JSON.Coded {
        public var value: String?
        @Named("displayName")
        public var displayName: String?

        public init(value: String? = nil, displayName: String? = nil) {
            self.value = value
            self.displayName = displayName
        }
    }
}
