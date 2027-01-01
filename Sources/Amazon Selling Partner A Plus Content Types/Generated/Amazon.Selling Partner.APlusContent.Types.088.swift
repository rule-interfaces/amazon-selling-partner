public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Faqs: Hashable, Sendable, JSON.Coded {
        public var faq: Amazon.`Selling Partner`.APlusContent.Faq

        public init(faq: Amazon.`Selling Partner`.APlusContent.Faq) {
            self.faq = faq
        }
    }
}
