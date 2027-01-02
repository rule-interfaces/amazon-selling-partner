public import JSON

extension Amazon.`Selling Partner`.DataKiosk.Economics {
    public enum PreviewFeeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case agedInventorySurcharge
        case baseFbaFulfillmentFee
        case baseMonthlyStorageFee
        case closingFees
        case couponUpfrontFee
        case couponVariableFee
        case dealUpfrontFee
        case dealVariableFee
        case digitalServicesFeeFba
        case digitalServicesFeeSoa
        case fbaDisposalFee
        case fbaFulfillmentFees
        case fbaInboundPlacementServiceFee
        case fbaRemovalFee
        case fuelAndLogisticsRelatedSurcharge
        case highReturnRateFee
        case lowInventoryLevelFee
        case monthlyInventoryStorageFees
        case panEuOversizeFee
        case perItemSellingFees
        case referralFees
        case returnProcessingFee
        case sponsoredProductsCharges
        case storageUtilizationSurcharge
        case other(String)
    }
}

extension Amazon.`Selling Partner`.DataKiosk.Economics.PreviewFeeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AGED_INVENTORY_SURCHARGE": .agedInventorySurcharge
            case "BASE_FBA_FULFILLMENT_FEE": .baseFbaFulfillmentFee
            case "BASE_MONTHLY_STORAGE_FEE": .baseMonthlyStorageFee
            case "CLOSING_FEES": .closingFees
            case "COUPON_UPFRONT_FEE": .couponUpfrontFee
            case "COUPON_VARIABLE_FEE": .couponVariableFee
            case "DEAL_UPFRONT_FEE": .dealUpfrontFee
            case "DEAL_VARIABLE_FEE": .dealVariableFee
            case "DIGITAL_SERVICES_FEE_FBA": .digitalServicesFeeFba
            case "DIGITAL_SERVICES_FEE_SOA": .digitalServicesFeeSoa
            case "FBA_DISPOSAL_FEE": .fbaDisposalFee
            case "FBA_FULFILLMENT_FEES": .fbaFulfillmentFees
            case "FBA_INBOUND_PLACEMENT_SERVICE_FEE": .fbaInboundPlacementServiceFee
            case "FBA_REMOVAL_FEE": .fbaRemovalFee
            case "FUEL_AND_LOGISTICS_RELATED_SURCHARGE": .fuelAndLogisticsRelatedSurcharge
            case "HIGH_RETURN_RATE_FEE": .highReturnRateFee
            case "LOW_INVENTORY_LEVEL_FEE": .lowInventoryLevelFee
            case "MONTHLY_INVENTORY_STORAGE_FEES": .monthlyInventoryStorageFees
            case "PAN_EU_OVERSIZE_FEE": .panEuOversizeFee
            case "PER_ITEM_SELLING_FEES": .perItemSellingFees
            case "REFERRAL_FEES": .referralFees
            case "RETURN_PROCESSING_FEE": .returnProcessingFee
            case "SPONSORED_PRODUCTS_CHARGES": .sponsoredProductsCharges
            case "STORAGE_UTILIZATION_SURCHARGE": .storageUtilizationSurcharge
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .agedInventorySurcharge: "AGED_INVENTORY_SURCHARGE"
        case .baseFbaFulfillmentFee: "BASE_FBA_FULFILLMENT_FEE"
        case .baseMonthlyStorageFee: "BASE_MONTHLY_STORAGE_FEE"
        case .closingFees: "CLOSING_FEES"
        case .couponUpfrontFee: "COUPON_UPFRONT_FEE"
        case .couponVariableFee: "COUPON_VARIABLE_FEE"
        case .dealUpfrontFee: "DEAL_UPFRONT_FEE"
        case .dealVariableFee: "DEAL_VARIABLE_FEE"
        case .digitalServicesFeeFba: "DIGITAL_SERVICES_FEE_FBA"
        case .digitalServicesFeeSoa: "DIGITAL_SERVICES_FEE_SOA"
        case .fbaDisposalFee: "FBA_DISPOSAL_FEE"
        case .fbaFulfillmentFees: "FBA_FULFILLMENT_FEES"
        case .fbaInboundPlacementServiceFee: "FBA_INBOUND_PLACEMENT_SERVICE_FEE"
        case .fbaRemovalFee: "FBA_REMOVAL_FEE"
        case .fuelAndLogisticsRelatedSurcharge: "FUEL_AND_LOGISTICS_RELATED_SURCHARGE"
        case .highReturnRateFee: "HIGH_RETURN_RATE_FEE"
        case .lowInventoryLevelFee: "LOW_INVENTORY_LEVEL_FEE"
        case .monthlyInventoryStorageFees: "MONTHLY_INVENTORY_STORAGE_FEES"
        case .panEuOversizeFee: "PAN_EU_OVERSIZE_FEE"
        case .perItemSellingFees: "PER_ITEM_SELLING_FEES"
        case .referralFees: "REFERRAL_FEES"
        case .returnProcessingFee: "RETURN_PROCESSING_FEE"
        case .sponsoredProductsCharges: "SPONSORED_PRODUCTS_CHARGES"
        case .storageUtilizationSurcharge: "STORAGE_UTILIZATION_SURCHARGE"
        case .other(let value): value
        }
    }
}
