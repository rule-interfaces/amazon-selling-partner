public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListPackingGroupBoxesResponse: Hashable, Sendable, JSON.Coded {
        public var boxes: [Amazon.`Selling Partner`.FulfillmentInbound.Box]
        public var pagination: Amazon.`Selling Partner`.FulfillmentInbound.Pagination?

        public init(boxes: [Amazon.`Selling Partner`.FulfillmentInbound.Box], pagination: Amazon.`Selling Partner`.FulfillmentInbound.Pagination? = nil) {
            self.boxes = boxes
            self.pagination = pagination
        }
    }
}
