public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentInformation: Hashable, Sendable, JSON.Coded {
        @Named("paymentTransactionId")
        public var paymentTransactionId: String
        @Named("paymentMode")
        public var paymentMode: String
        @Named("paymentDate")
        public var paymentDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(paymentTransactionId: String, paymentMode: String, paymentDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.paymentTransactionId = paymentTransactionId
            self.paymentMode = paymentMode
            self.paymentDate = paymentDate
        }
    }
}
