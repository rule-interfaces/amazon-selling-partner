import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDeliveryChallanDocumentResponse: Hashable, Sendable, JSON.Coded {
        @Named("documentDownload")
        public var documentDownload: Amazon.SellingPartner.FulfillmentInbound.DocumentDownload

        public init(documentDownload: Amazon.SellingPartner.FulfillmentInbound.DocumentDownload) {
            self.documentDownload = documentDownload
        }
    }
}
