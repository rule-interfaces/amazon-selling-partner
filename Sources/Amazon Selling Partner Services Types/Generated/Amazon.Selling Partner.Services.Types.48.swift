public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.Services {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemDelivery: Hashable, Sendable, JSON.Coded {
        @Named("estimatedDeliveryDate")
        public var estimatedDeliveryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("itemDeliveryPromise")
        public var itemDeliveryPromise: Amazon.`Selling Partner`.Services.ItemDeliveryPromise?

        public init(estimatedDeliveryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, itemDeliveryPromise: Amazon.`Selling Partner`.Services.ItemDeliveryPromise? = nil) {
            self.estimatedDeliveryDate = estimatedDeliveryDate
            self.itemDeliveryPromise = itemDeliveryPromise
        }
    }
}
