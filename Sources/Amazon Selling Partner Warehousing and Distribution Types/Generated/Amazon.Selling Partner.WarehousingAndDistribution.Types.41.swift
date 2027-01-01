public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.WarehousingAndDistribution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExpirationDetails: Hashable, Sendable, JSON.Coded {
        public var expiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("onhandQuantity")
        public var onhandQuantity: Int64?

        public init(expiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, onhandQuantity: Int64? = nil) {
            self.expiration = expiration
            self.onhandQuantity = onhandQuantity
        }
    }
}
