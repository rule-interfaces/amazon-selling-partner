public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FBAInventory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResearchingQuantityEntry: Hashable, Sendable, JSON.Coded {
        public var name: Amazon.`Selling Partner`.FBAInventory.ResearchingQuantityEntry.Name
        public var quantity: Int64

        public init(name: Amazon.`Selling Partner`.FBAInventory.ResearchingQuantityEntry.Name, quantity: Int64) {
            self.name = name
            self.quantity = quantity
        }
    }
}

extension Amazon.`Selling Partner`.FBAInventory.ResearchingQuantityEntry.Name {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "researchingQuantityInShortTerm": .researchingQuantityInShortTerm
            case "researchingQuantityInMidTerm": .researchingQuantityInMidTerm
            case "researchingQuantityInLongTerm": .researchingQuantityInLongTerm
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .researchingQuantityInShortTerm: "researchingQuantityInShortTerm"
        case .researchingQuantityInMidTerm: "researchingQuantityInMidTerm"
        case .researchingQuantityInLongTerm: "researchingQuantityInLongTerm"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.FBAInventory.ResearchingQuantityEntry {
    public enum Name: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case researchingQuantityInShortTerm
        case researchingQuantityInMidTerm
        case researchingQuantityInLongTerm
        case other(String)
    }
}
