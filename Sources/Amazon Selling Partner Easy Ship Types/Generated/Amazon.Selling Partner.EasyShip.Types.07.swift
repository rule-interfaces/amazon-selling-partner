public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.EasyShip {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Packages: Hashable, Sendable, JSON.Coded {
        public var packages: [Amazon.`Selling Partner`.EasyShip.Package]

        public init(packages: [Amazon.`Selling Partner`.EasyShip.Package]) {
            self.packages = packages
        }
    }
}
