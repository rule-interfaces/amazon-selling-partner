public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.SellingPartner.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchOrdersResponse: Hashable, Sendable, JSON.Coded {
        public var orders: [Amazon.SellingPartner.Orders.Order]
        public var pagination: Amazon.SellingPartner.Orders.Pagination?
        @Named("lastUpdatedBefore")
        public var lastUpdatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("createdBefore")
        public var createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            orders: [Amazon.SellingPartner.Orders.Order],
            pagination: Amazon.SellingPartner.Orders.Pagination? = nil,
            lastUpdatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.orders = orders
            self.pagination = pagination
            self.lastUpdatedBefore = lastUpdatedBefore
            self.createdBefore = createdBefore
        }
    }
}
