public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Faqs: Hashable, Sendable, JSON.Coded {
        public var faq: Amazon.SellingPartner.APlusContent.Faq

        public init(faq: Amazon.SellingPartner.APlusContent.Faq) {
            self.faq = faq
        }
    }
}
