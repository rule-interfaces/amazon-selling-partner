import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentApplication: Hashable, Sendable, JSON.Coded {
        @Named("paymentPreferences")
        public var paymentPreferences: Amazon.SellingPartner.Orders.PaymentPreferences?
        public var applicants: [Amazon.SellingPartner.Orders.Applicant]?

        public init(paymentPreferences: Amazon.SellingPartner.Orders.PaymentPreferences? = nil, applicants: [Amazon.SellingPartner.Orders.Applicant]? = nil) {
            self.paymentPreferences = paymentPreferences
            self.applicants = applicants
        }
    }
}
