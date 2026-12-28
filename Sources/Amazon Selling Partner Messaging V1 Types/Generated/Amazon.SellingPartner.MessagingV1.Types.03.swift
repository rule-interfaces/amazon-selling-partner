public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.MessagingV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateConfirmDeliveryDetailsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Amazon.SellingPartner.MessagingV1.Error]?

        public init(errors: [Amazon.SellingPartner.MessagingV1.Error]? = nil) {
            self.errors = errors
        }
    }
}
