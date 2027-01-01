import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricingV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrimeInformationType: Hashable, Sendable, JSON.Coded {
        @Named("IsPrime")
        public var isPrime: Bool
        @Named("IsNationalPrime")
        public var isNationalPrime: Bool

        public init(isPrime: Bool, isNationalPrime: Bool) {
            self.isPrime = isPrime
            self.isNationalPrime = isNationalPrime
        }
    }
}
