public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.MessagingV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateConfirmCustomizationDetailsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Amazon.`Selling Partner`.MessagingV1.Error]?

        public init(errors: [Amazon.`Selling Partner`.MessagingV1.Error]? = nil) {
            self.errors = errors
        }
    }
}
