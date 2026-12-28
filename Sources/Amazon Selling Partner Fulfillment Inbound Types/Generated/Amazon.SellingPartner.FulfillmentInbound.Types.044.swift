import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PackageGroupingInput: Hashable, Sendable, JSON.Coded {
        public var boxes: [Amazon.SellingPartner.FulfillmentInbound.BoxInput]
        @Named("packingGroupId")
        public var packingGroupId: String?
        @Named("shipmentId")
        public var shipmentId: String?

        public init(boxes: [Amazon.SellingPartner.FulfillmentInbound.BoxInput], packingGroupId: String? = nil, shipmentId: String? = nil) {
            self.boxes = boxes
            self.packingGroupId = packingGroupId
            self.shipmentId = shipmentId
        }
    }
}
