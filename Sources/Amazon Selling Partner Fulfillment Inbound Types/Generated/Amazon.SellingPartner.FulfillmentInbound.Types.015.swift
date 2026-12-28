import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListShipmentContentUpdatePreviewsResponse: Hashable, Sendable, JSON.Coded {
        @Named("contentUpdatePreviews")
        public var contentUpdatePreviews: [Amazon.SellingPartner.FulfillmentInbound.ContentUpdatePreview]
        public var pagination: Amazon.SellingPartner.FulfillmentInbound.Pagination?

        public init(contentUpdatePreviews: [Amazon.SellingPartner.FulfillmentInbound.ContentUpdatePreview], pagination: Amazon.SellingPartner.FulfillmentInbound.Pagination? = nil) {
            self.contentUpdatePreviews = contentUpdatePreviews
            self.pagination = pagination
        }
    }
}
