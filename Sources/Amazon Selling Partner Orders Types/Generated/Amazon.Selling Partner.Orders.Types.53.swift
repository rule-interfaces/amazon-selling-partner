import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemCancellationExecution: Hashable, Sendable, JSON.Coded {
        @Named("cancelledBy")
        public var cancelledBy: String?
        @Named("cancelReason")
        public var cancelReason: String?

        public init(cancelledBy: String? = nil, cancelReason: String? = nil) {
            self.cancelledBy = cancelledBy
            self.cancelReason = cancelReason
        }
    }
}
