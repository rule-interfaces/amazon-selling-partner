public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ActionPlans {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LocalizedText: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var locale: String

        public init(text: String, locale: String) {
            self.text = text
            self.locale = locale
        }
    }
}
