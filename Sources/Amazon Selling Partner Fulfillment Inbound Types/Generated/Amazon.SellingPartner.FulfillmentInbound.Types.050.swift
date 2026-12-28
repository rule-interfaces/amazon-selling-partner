import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateMarketplaceItemLabelsResponse: Hashable, Sendable, JSON.Coded {
        @Named("documentDownloads")
        public var documentDownloads: [Amazon.SellingPartner.FulfillmentInbound.DocumentDownload]

        public init(documentDownloads: [Amazon.SellingPartner.FulfillmentInbound.DocumentDownload]) {
            self.documentDownloads = documentDownloads
        }
    }
}
