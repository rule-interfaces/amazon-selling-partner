public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchOrdersResponse: Hashable, Sendable, JSON.Coded {
        public var orders: [Amazon.`Selling Partner`.Orders.Order]
        public var pagination: Amazon.`Selling Partner`.Orders.Pagination?
        @Named("lastUpdatedBefore")
        public var lastUpdatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("createdBefore")
        public var createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            orders: [Amazon.`Selling Partner`.Orders.Order],
            pagination: Amazon.`Selling Partner`.Orders.Pagination? = nil,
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
