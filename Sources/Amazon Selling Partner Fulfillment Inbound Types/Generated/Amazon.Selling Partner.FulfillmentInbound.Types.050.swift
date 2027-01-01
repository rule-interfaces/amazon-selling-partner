import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateMarketplaceItemLabelsResponse: Hashable, Sendable, JSON.Coded {
        @Named("documentDownloads")
        public var documentDownloads: [Amazon.`Selling Partner`.FulfillmentInbound.DocumentDownload]

        public init(documentDownloads: [Amazon.`Selling Partner`.FulfillmentInbound.DocumentDownload]) {
            self.documentDownloads = documentDownloads
        }
    }
}
