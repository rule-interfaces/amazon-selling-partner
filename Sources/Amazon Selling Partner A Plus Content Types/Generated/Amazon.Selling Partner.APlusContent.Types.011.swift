public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Description: Hashable, Sendable, JSON.Coded {
        public var locale: String
        public var value: String

        public init(locale: String, value: String) {
            self.locale = locale
            self.value = value
        }
    }
}
