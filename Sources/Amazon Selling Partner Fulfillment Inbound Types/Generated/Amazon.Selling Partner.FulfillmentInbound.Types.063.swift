public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RequestedUpdates: Hashable, Sendable, JSON.Coded {
        public var boxes: [Amazon.`Selling Partner`.FulfillmentInbound.BoxUpdateInput]?
        public var items: [Amazon.`Selling Partner`.FulfillmentInbound.ItemInput]?

        public init(boxes: [Amazon.`Selling Partner`.FulfillmentInbound.BoxUpdateInput]? = nil, items: [Amazon.`Selling Partner`.FulfillmentInbound.ItemInput]? = nil) {
            self.boxes = boxes
            self.items = items
        }
    }
}
