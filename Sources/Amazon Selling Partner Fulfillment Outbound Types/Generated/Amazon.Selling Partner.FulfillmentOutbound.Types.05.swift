import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetOrderPreviewResponse: Hashable, Sendable, JSON.Coded {
        @Named("plannedShipments")
        public var plannedShipments: [Amazon.`Selling Partner`.FulfillmentOutbound.PreviewPlannedShipment]
        public var constraints: [Amazon.`Selling Partner`.FulfillmentOutbound.Constraint]?

        public init(plannedShipments: [Amazon.`Selling Partner`.FulfillmentOutbound.PreviewPlannedShipment], constraints: [Amazon.`Selling Partner`.FulfillmentOutbound.Constraint]? = nil) {
            self.plannedShipments = plannedShipments
            self.constraints = constraints
        }
    }
}
