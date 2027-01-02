import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.DataKiosk.Economics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Product: Hashable, Sendable, JSON.Coded {
        public var identifier: Amazon.`Selling Partner`.DataKiosk.Economics.ProductIdentifier
        @Named("inputContext")
        public var inputContext: Amazon.`Selling Partner`.DataKiosk.Economics.ProductInputContext?

        public init(identifier: Amazon.`Selling Partner`.DataKiosk.Economics.ProductIdentifier, inputContext: Amazon.`Selling Partner`.DataKiosk.Economics.ProductInputContext? = nil) {
            self.identifier = identifier
            self.inputContext = inputContext
        }
    }
}
