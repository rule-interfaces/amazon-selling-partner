import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.SupplySources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateSupplySourceResponse: Hashable, Sendable, JSON.Coded {
        @Named("supplySourceId")
        public var supplySourceId: String
        @Named("supplySourceCode")
        public var supplySourceCode: String

        public init(supplySourceId: String, supplySourceCode: String) {
            self.supplySourceId = supplySourceId
            self.supplySourceCode = supplySourceCode
        }
    }
}
