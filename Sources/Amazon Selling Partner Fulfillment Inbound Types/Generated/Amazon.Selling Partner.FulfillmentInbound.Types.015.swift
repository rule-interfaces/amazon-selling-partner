import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListShipmentContentUpdatePreviewsResponse: Hashable, Sendable, JSON.Coded {
        @Named("contentUpdatePreviews")
        public var contentUpdatePreviews: [Amazon.`Selling Partner`.FulfillmentInbound.ContentUpdatePreview]
        public var pagination: Amazon.`Selling Partner`.FulfillmentInbound.Pagination?

        public init(contentUpdatePreviews: [Amazon.`Selling Partner`.FulfillmentInbound.ContentUpdatePreview], pagination: Amazon.`Selling Partner`.FulfillmentInbound.Pagination? = nil) {
            self.contentUpdatePreviews = contentUpdatePreviews
            self.pagination = pagination
        }
    }
}
