public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payment: Hashable, Sendable, JSON.Coded {
        @Named("paymentId")
        public var paymentId: String?
        @Named("paymentMethod")
        public var paymentMethod: String?
        @Named("paymentTime")
        public var paymentTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(paymentId: String? = nil, paymentMethod: String? = nil, paymentTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.paymentId = paymentId
            self.paymentMethod = paymentMethod
            self.paymentTime = paymentTime
        }
    }
}
