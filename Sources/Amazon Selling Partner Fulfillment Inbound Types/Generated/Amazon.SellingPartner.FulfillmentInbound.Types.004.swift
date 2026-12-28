public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListPackingGroupBoxesResponse: Hashable, Sendable, JSON.Coded {
        public var boxes: [Amazon.SellingPartner.FulfillmentInbound.Box]
        public var pagination: Amazon.SellingPartner.FulfillmentInbound.Pagination?

        public init(boxes: [Amazon.SellingPartner.FulfillmentInbound.Box], pagination: Amazon.SellingPartner.FulfillmentInbound.Pagination? = nil) {
            self.boxes = boxes
            self.pagination = pagination
        }
    }
}
