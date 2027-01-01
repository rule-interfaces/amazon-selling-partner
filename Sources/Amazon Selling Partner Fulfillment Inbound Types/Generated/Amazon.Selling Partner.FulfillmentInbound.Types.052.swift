import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MskuPrepDetailInput: Hashable, Sendable, JSON.Coded {
        public var msku: String
        @Named("prepCategory")
        public var prepCategory: Amazon.`Selling Partner`.FulfillmentInbound.MskuPrepDetailInput.PrepCategory
        @Named("prepTypes")
        public var prepTypes: [Amazon.`Selling Partner`.FulfillmentInbound.MskuPrepDetailInput.PrepTypes]

        public init(
            msku: String,
            prepCategory: Amazon.`Selling Partner`.FulfillmentInbound.MskuPrepDetailInput.PrepCategory,
            prepTypes: [Amazon.`Selling Partner`.FulfillmentInbound.MskuPrepDetailInput.PrepTypes]
        ) {
            self.msku = msku
            self.prepCategory = prepCategory
            self.prepTypes = prepTypes
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.MskuPrepDetailInput.PrepCategory {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADULT": .adult
            case "BABY": .baby
            case "FC_PROVIDED": .fcProvided
            case "FRAGILE": .fragile
            case "GRANULAR": .granular
            case "HANGER": .hanger
            case "LIQUID": .liquid
            case "PERFORATED": .perforated
            case "SET": .set
            case "SHARP": .sharp
            case "SMALL": .small
            case "TEXTILE": .textile
            case "UNKNOWN": .unknown
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adult: "ADULT"
        case .baby: "BABY"
        case .fcProvided: "FC_PROVIDED"
        case .fragile: "FRAGILE"
        case .granular: "GRANULAR"
        case .hanger: "HANGER"
        case .liquid: "LIQUID"
        case .perforated: "PERFORATED"
        case .set: "SET"
        case .sharp: "SHARP"
        case .small: "SMALL"
        case .textile: "TEXTILE"
        case .unknown: "UNKNOWN"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.MskuPrepDetailInput.PrepTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ITEM_BLACK_SHRINKWRAP": .itemBlackShrinkwrap
            case "ITEM_BLANKSTK": .itemBlankstk
            case "ITEM_BOXING": .itemBoxing
            case "ITEM_BUBBLEWRAP": .itemBubblewrap
            case "ITEM_CAP_SEALING": .itemCapSealing
            case "ITEM_DEBUNDLE": .itemDebundle
            case "ITEM_HANG_GARMENT": .itemHangGarment
            case "ITEM_LABELING": .itemLabeling
            case "ITEM_NO_PREP": .itemNoPrep
            case "ITEM_POLYBAGGING": .itemPolybagging
            case "ITEM_RMOVHANG": .itemRmovhang
            case "ITEM_SETCREAT": .itemSetcreat
            case "ITEM_SETSTK": .itemSetstk
            case "ITEM_SIOC": .itemSioc
            case "ITEM_SUFFOSTK": .itemSuffostk
            case "ITEM_TAPING": .itemTaping
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .itemBlackShrinkwrap: "ITEM_BLACK_SHRINKWRAP"
        case .itemBlankstk: "ITEM_BLANKSTK"
        case .itemBoxing: "ITEM_BOXING"
        case .itemBubblewrap: "ITEM_BUBBLEWRAP"
        case .itemCapSealing: "ITEM_CAP_SEALING"
        case .itemDebundle: "ITEM_DEBUNDLE"
        case .itemHangGarment: "ITEM_HANG_GARMENT"
        case .itemLabeling: "ITEM_LABELING"
        case .itemNoPrep: "ITEM_NO_PREP"
        case .itemPolybagging: "ITEM_POLYBAGGING"
        case .itemRmovhang: "ITEM_RMOVHANG"
        case .itemSetcreat: "ITEM_SETCREAT"
        case .itemSetstk: "ITEM_SETSTK"
        case .itemSioc: "ITEM_SIOC"
        case .itemSuffostk: "ITEM_SUFFOSTK"
        case .itemTaping: "ITEM_TAPING"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.MskuPrepDetailInput {
    public enum PrepCategory: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adult
        case baby
        case fcProvided
        case fragile
        case granular
        case hanger
        case liquid
        case perforated
        case set
        case sharp
        case small
        case textile
        case unknown
        case none
        case other(String)
    }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.MskuPrepDetailInput {
    public enum PrepTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case itemBlackShrinkwrap
        case itemBlankstk
        case itemBoxing
        case itemBubblewrap
        case itemCapSealing
        case itemDebundle
        case itemHangGarment
        case itemLabeling
        case itemNoPrep
        case itemPolybagging
        case itemRmovhang
        case itemSetcreat
        case itemSetstk
        case itemSioc
        case itemSuffostk
        case itemTaping
        case other(String)
    }
}
