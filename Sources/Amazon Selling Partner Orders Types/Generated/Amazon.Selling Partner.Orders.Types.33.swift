import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemCancellation: Hashable, Sendable, JSON.Coded {
        @Named("cancellationRequest")
        public var cancellationRequest: Amazon.`Selling Partner`.Orders.ItemCancellationRequest?
        @Named("cancellationExecution")
        public var cancellationExecution: Amazon.`Selling Partner`.Orders.ItemCancellationExecution?

        public init(cancellationRequest: Amazon.`Selling Partner`.Orders.ItemCancellationRequest? = nil, cancellationExecution: Amazon.`Selling Partner`.Orders.ItemCancellationExecution? = nil) {
            self.cancellationRequest = cancellationRequest
            self.cancellationExecution = cancellationExecution
        }
    }
}
