import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetFulfillmentPreviewResult: Hashable, Sendable, JSON.Coded {
        @Named("fulfillmentPreviews")
        public var fulfillmentPreviews: [Amazon.SellingPartner.FulfillmentOutboundV2020.FulfillmentPreview]?

        public init(fulfillmentPreviews: [Amazon.SellingPartner.FulfillmentOutboundV2020.FulfillmentPreview]? = nil) {
            self.fulfillmentPreviews = fulfillmentPreviews
        }
    }
}
