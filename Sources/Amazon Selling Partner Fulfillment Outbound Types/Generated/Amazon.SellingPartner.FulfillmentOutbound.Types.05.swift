import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetOrderPreviewResponse: Hashable, Sendable, JSON.Coded {
        @Named("plannedShipments")
        public var plannedShipments: [Amazon.SellingPartner.FulfillmentOutbound.PreviewPlannedShipment]
        public var constraints: [Amazon.SellingPartner.FulfillmentOutbound.Constraint]?

        public init(plannedShipments: [Amazon.SellingPartner.FulfillmentOutbound.PreviewPlannedShipment], constraints: [Amazon.SellingPartner.FulfillmentOutbound.Constraint]? = nil) {
            self.plannedShipments = plannedShipments
            self.constraints = constraints
        }
    }
}
