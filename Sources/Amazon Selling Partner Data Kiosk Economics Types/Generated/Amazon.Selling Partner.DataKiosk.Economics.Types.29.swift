import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.DataKiosk.Economics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductInputContext: Hashable, Sendable, JSON.Coded {
        @Named("historicalAverageWeeklySales")
        public var historicalAverageWeeklySales: Int64?
        @Named("itemPrice")
        public var itemPrice: Amazon.`Selling Partner`.DataKiosk.Economics.AmountInput?
        @Named("sendToAWDQuantity")
        public var sendToAwdQuantity: Int64?
        @Named("shipmentLeadTime")
        public var shipmentLeadTime: Int64?
        @Named("shippingCost")
        public var shippingCost: Amazon.`Selling Partner`.DataKiosk.Economics.AmountInput?
        @Named("unitPerCarton")
        public var unitPerCarton: Int64?

        public init(
            historicalAverageWeeklySales: Int64? = nil,
            itemPrice: Amazon.`Selling Partner`.DataKiosk.Economics.AmountInput? = nil,
            sendToAwdQuantity: Int64? = nil,
            shipmentLeadTime: Int64? = nil,
            shippingCost: Amazon.`Selling Partner`.DataKiosk.Economics.AmountInput? = nil,
            unitPerCarton: Int64? = nil
        ) {
            self.historicalAverageWeeklySales = historicalAverageWeeklySales
            self.itemPrice = itemPrice
            self.sendToAwdQuantity = sendToAwdQuantity
            self.shipmentLeadTime = shipmentLeadTime
            self.shippingCost = shippingCost
            self.unitPerCarton = unitPerCarton
        }
    }
}
