public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.EasyShip {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Packages: Hashable, Sendable, JSON.Coded {
        public var packages: [Amazon.SellingPartner.EasyShip.Package]

        public init(packages: [Amazon.SellingPartner.EasyShip.Package]) {
            self.packages = packages
        }
    }
}
