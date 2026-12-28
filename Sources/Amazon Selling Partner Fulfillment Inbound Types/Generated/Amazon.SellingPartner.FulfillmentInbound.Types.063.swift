public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RequestedUpdates: Hashable, Sendable, JSON.Coded {
        public var boxes: [Amazon.SellingPartner.FulfillmentInbound.BoxUpdateInput]?
        public var items: [Amazon.SellingPartner.FulfillmentInbound.ItemInput]?

        public init(boxes: [Amazon.SellingPartner.FulfillmentInbound.BoxUpdateInput]? = nil, items: [Amazon.SellingPartner.FulfillmentInbound.ItemInput]? = nil) {
            self.boxes = boxes
            self.items = items
        }
    }
}
