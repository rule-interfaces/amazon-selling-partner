import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemCancellation: Hashable, Sendable, JSON.Coded {
        @Named("cancellationRequest")
        public var cancellationRequest: Amazon.SellingPartner.Orders.ItemCancellationRequest?
        @Named("cancellationExecution")
        public var cancellationExecution: Amazon.SellingPartner.Orders.ItemCancellationExecution?

        public init(cancellationRequest: Amazon.SellingPartner.Orders.ItemCancellationRequest? = nil, cancellationExecution: Amazon.SellingPartner.Orders.ItemCancellationExecution? = nil) {
            self.cancellationRequest = cancellationRequest
            self.cancellationExecution = cancellationExecution
        }
    }
}
