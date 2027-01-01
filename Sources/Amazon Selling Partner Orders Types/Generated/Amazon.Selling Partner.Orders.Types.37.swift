import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentApplication: Hashable, Sendable, JSON.Coded {
        @Named("paymentPreferences")
        public var paymentPreferences: Amazon.`Selling Partner`.Orders.PaymentPreferences?
        public var applicants: [Amazon.`Selling Partner`.Orders.Applicant]?

        public init(paymentPreferences: Amazon.`Selling Partner`.Orders.PaymentPreferences? = nil, applicants: [Amazon.`Selling Partner`.Orders.Applicant]? = nil) {
            self.paymentPreferences = paymentPreferences
            self.applicants = applicants
        }
    }
}
