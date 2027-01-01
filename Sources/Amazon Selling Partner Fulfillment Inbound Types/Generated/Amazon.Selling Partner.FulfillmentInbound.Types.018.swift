import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenerateShipmentContentUpdatePreviewsResponse: Hashable, Sendable, JSON.Coded {
        @Named("operationId")
        public var operationId: String

        public init(operationId: String) {
            self.operationId = operationId
        }
    }
}
