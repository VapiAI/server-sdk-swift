import Foundation

public final class SkillsClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Skills are in private beta, by invite only. See the [Skills guide](https://docs.vapi.ai/assistants/skills).
    ///
    /// - Parameter limit: This is the maximum number of items to return. Defaults to 100.
    /// - Parameter page: This is the page number to return. Defaults to 1.
    /// - Parameter sortOrder: This is the sort order for pagination. Defaults to 'DESC'.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func skillControllerFindAll(limit: Double? = nil, page: Double? = nil, sortOrder: SkillControllerFindAllRequestSortOrder? = nil, requestOptions: RequestOptions? = nil) async throws -> SkillPaginatedResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/skill",
            queryParams: [
                "limit": limit.map { .double($0) }, 
                "page": page.map { .double($0) }, 
                "sortOrder": sortOrder.map { .string($0.rawValue) }
            ],
            requestOptions: requestOptions,
            responseType: SkillPaginatedResponse.self
        )
    }

    /// Skills are in private beta, by invite only. See the [Skills guide](https://docs.vapi.ai/assistants/skills).
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func skillControllerCreate(request: Requests.CreateSkillDto, requestOptions: RequestOptions? = nil) async throws -> Skill {
        return try await httpClient.performRequest(
            method: .post,
            path: "/skill",
            body: request,
            requestOptions: requestOptions,
            responseType: Skill.self
        )
    }

    /// Skills are in private beta, by invite only. See the [Skills guide](https://docs.vapi.ai/assistants/skills).
    ///
    /// - Parameter id: The unique identifier for the resource.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func skillControllerFindOne(id: String, requestOptions: RequestOptions? = nil) async throws -> Skill {
        return try await httpClient.performRequest(
            method: .get,
            path: "/skill/\(id)",
            requestOptions: requestOptions,
            responseType: Skill.self
        )
    }

    /// Skills are in private beta, by invite only. See the [Skills guide](https://docs.vapi.ai/assistants/skills).
    ///
    /// - Parameter id: The unique identifier for the resource.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func skillControllerRemove(id: String, requestOptions: RequestOptions? = nil) async throws -> Skill {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/skill/\(id)",
            requestOptions: requestOptions,
            responseType: Skill.self
        )
    }

    /// Saves the skill. With versioning on, a change publishes a new version and an identical save publishes none. On the first save of a skill created while versioning was off, its current content is published as `v1` before the change. Skills are in private beta, by invite only. See the [Skills guide](https://docs.vapi.ai/assistants/skills).
    ///
    /// - Parameter id: The unique identifier for the resource.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func skillControllerUpdate(id: String, request: Requests.UpdateSkillDto, requestOptions: RequestOptions? = nil) async throws -> Skill {
        return try await httpClient.performRequest(
            method: .patch,
            path: "/skill/\(id)",
            body: request,
            requestOptions: requestOptions,
            responseType: Skill.self
        )
    }

    /// Lists the assistants that use this skill: the version each pins, or latest for assistants that follow it through model.skillIds. Skills are in private beta, by invite only. See the [Skills guide](https://docs.vapi.ai/assistants/skills).
    ///
    /// - Parameter id: The unique identifier for the resource.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func skillControllerUsage(id: String, requestOptions: RequestOptions? = nil) async throws -> SkillUsageResponseDto {
        return try await httpClient.performRequest(
            method: .get,
            path: "/skill/\(id)/usage",
            requestOptions: requestOptions,
            responseType: SkillUsageResponseDto.self
        )
    }

    /// Needs assistant versioning on for your organization; otherwise returns 400. Skills are in private beta, by invite only. See the [Skills guide](https://docs.vapi.ai/assistants/skills).
    ///
    /// - Parameter id: The unique identifier for the resource.
    /// - Parameter includeDeleted: When true, also returns soft-deleted versions. Defaults to false.
    /// - Parameter cursor: Opaque base64-encoded keyset cursor. Omit on first page.
    /// - Parameter limit: Page size, defaults to 25, capped at 100.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func skillControllerFindAllVersions(id: String, includeDeleted: Bool? = nil, cursor: String? = nil, limit: Double? = nil, requestOptions: RequestOptions? = nil) async throws -> SkillVersionPaginatedResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/skill/\(id)/versions",
            queryParams: [
                "includeDeleted": includeDeleted.map { .bool($0) }, 
                "cursor": cursor.map { .string($0) }, 
                "limit": limit.map { .double($0) }
            ],
            requestOptions: requestOptions,
            responseType: SkillVersionPaginatedResponse.self
        )
    }

    /// Needs assistant versioning on for your organization; otherwise returns 400. Skills are in private beta, by invite only. See the [Skills guide](https://docs.vapi.ai/assistants/skills).
    ///
    /// - Parameter includeDeleted: When true, returns the version even if soft-deleted. Defaults to false.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func skillControllerFindOneVersion(id: String, version: String, includeDeleted: Bool? = nil, requestOptions: RequestOptions? = nil) async throws -> SkillVersion {
        return try await httpClient.performRequest(
            method: .get,
            path: "/skill/\(id)/versions/\(version)",
            queryParams: [
                "includeDeleted": includeDeleted.map { .bool($0) }
            ],
            requestOptions: requestOptions,
            responseType: SkillVersion.self
        )
    }

    /// Needs assistant versioning on for your organization; otherwise returns 400. Skills are in private beta, by invite only. See the [Skills guide](https://docs.vapi.ai/assistants/skills).
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func skillControllerVersionMetadataUpdate(id: String, version: String, request: Requests.UpdateSkillVersionMetadataDto, requestOptions: RequestOptions? = nil) async throws -> SkillVersion {
        return try await httpClient.performRequest(
            method: .patch,
            path: "/skill/\(id)/versions/\(version)",
            body: request,
            requestOptions: requestOptions,
            responseType: SkillVersion.self
        )
    }
}