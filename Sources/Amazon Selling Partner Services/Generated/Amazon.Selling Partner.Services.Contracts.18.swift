public import Amazon_Selling_Partner_Services_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.Services.Path {
    public struct ServiceJobs: Sendable {
        package let contract: AmazonSellingPartnerServicesContracts.API
    }
}

extension Amazon.`Selling Partner`.Services.Path {
    public var serviceJobs: Amazon.`Selling Partner`.Services.Path.ServiceJobs { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.Services.Path.ServiceJobs {
    public func list(
        marketplaceIds: Amazon.`Selling Partner`.Services.Joined<String>,
        serviceOrderIds: Amazon.`Selling Partner`.Services.Joined<String>? = nil,
        productOrderIds: Amazon.`Selling Partner`.Services.Joined<String>? = nil,
        trackingIds: Amazon.`Selling Partner`.Services.Joined<String>? = nil,
        serviceJobStatus: Amazon.`Selling Partner`.Services.Joined<AmazonSellingPartnerServicesContracts.API.ServiceJobs.Request.ListQuery.ServiceJobStatus>? = nil,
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
        asins: Amazon.`Selling Partner`.Services.Joined<String>? = nil,
        requiredSkills: Amazon.`Selling Partner`.Services.Joined<String>? = nil,
        storeIds: Amazon.`Selling Partner`.Services.Joined<String>? = nil,
        providerServiceJobReferenceIds: Amazon.`Selling Partner`.Services.Joined<String>? = nil
    ) async throws(Amazon.`Selling Partner`.Services.Failure) -> Amazon.`Selling Partner`.Services.GetServiceJobsResponse {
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
        marketplaceIds: Amazon.`Selling Partner`.Services.Joined<String>,
        serviceOrderIds: Amazon.`Selling Partner`.Services.Joined<String>? = nil,
        productOrderIds: Amazon.`Selling Partner`.Services.Joined<String>? = nil,
        trackingIds: Amazon.`Selling Partner`.Services.Joined<String>? = nil,
        serviceJobStatus: Amazon.`Selling Partner`.Services.Joined<AmazonSellingPartnerServicesContracts.API.ServiceJobs.Request.ListQuery.ServiceJobStatus>? = nil,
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
        asins: Amazon.`Selling Partner`.Services.Joined<String>? = nil,
        requiredSkills: Amazon.`Selling Partner`.Services.Joined<String>? = nil,
        storeIds: Amazon.`Selling Partner`.Services.Joined<String>? = nil,
        providerServiceJobReferenceIds: Amazon.`Selling Partner`.Services.Joined<String>? = nil
    ) async throws(Amazon.`Selling Partner`.Services.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerServicesContracts.API.ServiceJobs.Reply.ListHeaders, Amazon.`Selling Partner`.Services.GetServiceJobsResponse>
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
