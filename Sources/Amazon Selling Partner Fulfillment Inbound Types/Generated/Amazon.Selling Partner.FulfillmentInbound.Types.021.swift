import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDeliveryChallanDocumentResponse: Hashable, Sendable, JSON.Coded {
        @Named("documentDownload")
        public var documentDownload: Amazon.`Selling Partner`.FulfillmentInbound.DocumentDownload

        public init(documentDownload: Amazon.`Selling Partner`.FulfillmentInbound.DocumentDownload) {
            self.documentDownload = documentDownload
        }
    }
}
