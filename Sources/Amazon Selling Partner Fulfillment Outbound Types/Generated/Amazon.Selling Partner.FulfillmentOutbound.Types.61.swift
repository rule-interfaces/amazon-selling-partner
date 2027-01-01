import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderPackingSlip: Hashable, Sendable, JSON.Coded {
        @Named("templateName")
        public var templateName: String?
        @Named("templateAttributes")
        public var templateAttributes: [String: String]?

        public init(templateName: String? = nil, templateAttributes: [String: String]? = nil) {
            self.templateName = templateName
            self.templateAttributes = templateAttributes
        }
    }
}
