public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.WarehousingAndDistribution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductQuantity: Hashable, Sendable, JSON.Coded {
        public var quantity: Int32
        public var sku: String
        public var attributes: [Amazon.`Selling Partner`.WarehousingAndDistribution.ProductAttribute]?
        public var expiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("prepDetails")
        public var prepDetails: Amazon.`Selling Partner`.WarehousingAndDistribution.PrepDetails?

        public init(
            quantity: Int32,
            sku: String,
            attributes: [Amazon.`Selling Partner`.WarehousingAndDistribution.ProductAttribute]? = nil,
            expiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            prepDetails: Amazon.`Selling Partner`.WarehousingAndDistribution.PrepDetails? = nil
        ) {
            self.quantity = quantity
            self.sku = sku
            self.attributes = attributes
            self.expiration = expiration
            self.prepDetails = prepDetails
        }
    }
}
