import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.OrdersV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RejectionReason: Hashable, Sendable, JSON.Coded {
        @Named("RejectionReasonId")
        public var rejectionReasonId: String
        @Named("RejectionReasonDescription")
        public var rejectionReasonDescription: String

        public init(rejectionReasonId: String, rejectionReasonDescription: String) {
            self.rejectionReasonId = rejectionReasonId
            self.rejectionReasonDescription = rejectionReasonDescription
        }
    }
}
