import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemCancellationRequest: Hashable, Sendable, JSON.Coded {
        public var requester: String?
        @Named("cancelReason")
        public var cancelReason: String?

        public init(requester: String? = nil, cancelReason: String? = nil) {
            self.requester = requester
            self.cancelReason = cancelReason
        }
    }
}
