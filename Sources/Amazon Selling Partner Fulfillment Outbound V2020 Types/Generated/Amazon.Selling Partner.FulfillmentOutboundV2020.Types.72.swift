import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeliveryDocument: Hashable, Sendable, JSON.Coded {
        @Named("documentType")
        public var documentType: String
        public var url: String?

        public init(documentType: String, url: String? = nil) {
            self.documentType = documentType
            self.url = url
        }
    }
}
