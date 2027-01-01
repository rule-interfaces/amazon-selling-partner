import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetFulfillmentPreviewResult: Hashable, Sendable, JSON.Coded {
        @Named("fulfillmentPreviews")
        public var fulfillmentPreviews: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.FulfillmentPreview]?

        public init(fulfillmentPreviews: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.FulfillmentPreview]? = nil) {
            self.fulfillmentPreviews = fulfillmentPreviews
        }
    }
}
