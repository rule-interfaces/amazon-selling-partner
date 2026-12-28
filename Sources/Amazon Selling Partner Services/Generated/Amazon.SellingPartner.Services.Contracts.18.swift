public import Amazon_Selling_Partner_Services_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.Services.Path {
    public struct ServiceJobs: Sendable {
        package let contract: AmazonSellingPartnerServicesContracts.API
    }
}

extension Amazon.SellingPartner.Services.Path {
    public var serviceJobs: Amazon.SellingPartner.Services.Path.ServiceJobs { .init(contract: contract) }
}

extension Amazon.SellingPartner.Services.Path.ServiceJobs {
    public func list(
        marketplaceIds: Amazon.SellingPartner.Services.Joined<String>,
        serviceOrderIds: Amazon.SellingPartner.Services.Joined<String>? = nil,
        productOrderIds: Amazon.SellingPartner.Services.Joined<String>? = nil,
        trackingIds: Amazon.SellingPartner.Services.Joined<String>? = nil,
        serviceJobStatus: Amazon.SellingPartner.Services.Joined<AmazonSellingPartnerServicesContracts.API.ServiceJobs.Request.ListQuery.ServiceJobStatus>? = nil,
        pageToken: String? = nil,
        pageSize: Int64? = nil,
        sortField: AmazonSellingPartnerServicesContracts.API.ServiceJobs.Request.ListQuery.SortField? = nil,
        sortOrder: AmazonSellingPartnerServicesContracts.API.ServiceJobs.Request.ListQuery.SortOrder? = nil,
        createdAfter: String? = nil,
        createdBefore: String? = nil,
        lastUpdatedAfter: String? = nil,
        lastUpdatedBefore: String? = nil,
        scheduleStartDate: String? = nil,
        scheduleEndDate: String? = nil,
        asins: Amazon.SellingPartner.Services.Joined<String>? = nil,
        requiredSkills: Amazon.SellingPartner.Services.Joined<String>? = nil,
        storeIds: Amazon.SellingPartner.Services.Joined<String>? = nil,
        providerServiceJobReferenceIds: Amazon.SellingPartner.Services.Joined<String>? = nil
    ) async throws(Amazon.SellingPartner.Services.Failure) -> Amazon.SellingPartner.Services.GetServiceJobsResponse {
        try await self.contract.serviceJobs.list(
            AmazonSellingPartnerServicesContracts.API.ServiceJobs.Request.ListQuery(
                marketplaceIds: marketplaceIds,
                serviceOrderIds: serviceOrderIds,
                productOrderIds: productOrderIds,
                trackingIds: trackingIds,
                serviceJobStatus: serviceJobStatus,
                pageToken: pageToken,
                pageSize: pageSize,
                sortField: sortField,
                sortOrder: sortOrder,
                createdAfter: createdAfter,
                createdBefore: createdBefore,
                lastUpdatedAfter: lastUpdatedAfter,
                lastUpdatedBefore: lastUpdatedBefore,
                scheduleStartDate: scheduleStartDate,
                scheduleEndDate: scheduleEndDate,
                asins: asins,
                requiredSkills: requiredSkills,
                storeIds: storeIds,
                providerServiceJobReferenceIds: providerServiceJobReferenceIds
            )
        ).body
    }

    public func listReply(
        marketplaceIds: Amazon.SellingPartner.Services.Joined<String>,
        serviceOrderIds: Amazon.SellingPartner.Services.Joined<String>? = nil,
        productOrderIds: Amazon.SellingPartner.Services.Joined<String>? = nil,
        trackingIds: Amazon.SellingPartner.Services.Joined<String>? = nil,
        serviceJobStatus: Amazon.SellingPartner.Services.Joined<AmazonSellingPartnerServicesContracts.API.ServiceJobs.Request.ListQuery.ServiceJobStatus>? = nil,
        pageToken: String? = nil,
        pageSize: Int64? = nil,
        sortField: AmazonSellingPartnerServicesContracts.API.ServiceJobs.Request.ListQuery.SortField? = nil,
        sortOrder: AmazonSellingPartnerServicesContracts.API.ServiceJobs.Request.ListQuery.SortOrder? = nil,
        createdAfter: String? = nil,
        createdBefore: String? = nil,
        lastUpdatedAfter: String? = nil,
        lastUpdatedBefore: String? = nil,
        scheduleStartDate: String? = nil,
        scheduleEndDate: String? = nil,
        asins: Amazon.SellingPartner.Services.Joined<String>? = nil,
        requiredSkills: Amazon.SellingPartner.Services.Joined<String>? = nil,
        storeIds: Amazon.SellingPartner.Services.Joined<String>? = nil,
        providerServiceJobReferenceIds: Amazon.SellingPartner.Services.Joined<String>? = nil
    ) async throws(Amazon.SellingPartner.Services.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerServicesContracts.API.ServiceJobs.Reply.ListHeaders, Amazon.SellingPartner.Services.GetServiceJobsResponse>
    {
        try await self.contract.serviceJobs.list(
            AmazonSellingPartnerServicesContracts.API.ServiceJobs.Request.ListQuery(
                marketplaceIds: marketplaceIds,
                serviceOrderIds: serviceOrderIds,
                productOrderIds: productOrderIds,
                trackingIds: trackingIds,
                serviceJobStatus: serviceJobStatus,
                pageToken: pageToken,
                pageSize: pageSize,
                sortField: sortField,
                sortOrder: sortOrder,
                createdAfter: createdAfter,
                createdBefore: createdBefore,
                lastUpdatedAfter: lastUpdatedAfter,
                lastUpdatedBefore: lastUpdatedBefore,
                scheduleStartDate: scheduleStartDate,
                scheduleEndDate: scheduleEndDate,
                asins: asins,
                requiredSkills: requiredSkills,
                storeIds: storeIds,
                providerServiceJobReferenceIds: providerServiceJobReferenceIds
            )
        )
    }
}
