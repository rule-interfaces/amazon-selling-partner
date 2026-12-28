import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Sales {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderMetricsInterval: Hashable, Sendable, JSON.Coded {
        public var interval: String
        @Named("unitCount")
        public var unitCount: Int64
        @Named("orderItemCount")
        public var orderItemCount: Int64
        @Named("orderCount")
        public var orderCount: Int64
        @Named("averageUnitPrice")
        public var averageUnitPrice: Amazon.SellingPartner.Sales.Money
        @Named("totalSales")
        public var totalSales: Amazon.SellingPartner.Sales.Money

        public init(interval: String, unitCount: Int64, orderItemCount: Int64, orderCount: Int64, averageUnitPrice: Amazon.SellingPartner.Sales.Money, totalSales: Amazon.SellingPartner.Sales.Money) {
            self.interval = interval
            self.unitCount = unitCount
            self.orderItemCount = orderItemCount
            self.orderCount = orderCount
            self.averageUnitPrice = averageUnitPrice
            self.totalSales = totalSales
        }
    }
}
