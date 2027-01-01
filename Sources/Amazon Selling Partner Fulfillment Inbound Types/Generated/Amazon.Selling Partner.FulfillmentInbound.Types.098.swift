public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Quote: Hashable, Sendable, JSON.Coded {
        public var cost: Amazon.`Selling Partner`.FulfillmentInbound.Currency
        public var expiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("voidableUntil")
        public var voidableUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            cost: Amazon.`Selling Partner`.FulfillmentInbound.Currency,
            expiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            voidableUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.cost = cost
            self.expiration = expiration
            self.voidableUntil = voidableUntil
        }
    }
}
