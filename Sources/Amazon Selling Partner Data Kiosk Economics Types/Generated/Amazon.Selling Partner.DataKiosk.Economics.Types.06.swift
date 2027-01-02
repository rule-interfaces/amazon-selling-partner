public import GraphQL_Interface

extension Amazon.`Selling Partner`.DataKiosk.Economics {
    public enum EconomicsProperty {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.Economics.EconomicsProperty> {
    public var propertyName: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.EconomicsProperty, String> { .init("propertyName") }

    public var propertyValue: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.EconomicsProperty, String> { .init("propertyValue") }
}
