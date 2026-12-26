import Foundation

extension Requests {
    public struct UpdateSkillDto: Codable, Hashable, Sendable {
        /// This is the name of the skill. The assistant sees it in the `load_skill`
        /// tool, so it must be lowercase letters, digits and single hyphens
        /// (kebab-case), at most 64 characters.
        public let name: String?
        /// This is the description of the skill. The assistant reads it to decide
        /// when to load the skill, so say what it covers and when to use it.
        public let description: String?
        /// Markdown instructions loaded into the conversation when the assistant
        /// calls the `load_skill` tool. Supports call variables such as
        /// `{{customer.number}}`, filled in when the skill loads.
        public let content: String?
        /// These are the function names of the assistant tools this skill owns.
        /// Until the assistant loads this skill in a conversation, a call to one of
        /// them is refused with a note to load the skill first, so the procedure's
        /// steps are in front of the model before it acts. A tool that several
        /// skills list is allowed once any of them is loaded. Leave it empty for a
        /// skill that only gives instructions. `load_skill` is reserved for the tool
        /// that loads skills and is refused.
        public let toolNames: Nullable<[String]>?
        /// This is optional metadata stored with the skill, such as the remaining
        /// frontmatter fields of an imported SKILL.md. Vapi stores it as given and
        /// does not read it.
        public let metadata: Nullable<[String: JSONValue]>?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            name: String? = nil,
            description: String? = nil,
            content: String? = nil,
            toolNames: Nullable<[String]>? = nil,
            metadata: Nullable<[String: JSONValue]>? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.name = name
            self.description = description
            self.content = content
            self.toolNames = toolNames
            self.metadata = metadata
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.name = try container.decodeIfPresent(String.self, forKey: .name)
            self.description = try container.decodeIfPresent(String.self, forKey: .description)
            self.content = try container.decodeIfPresent(String.self, forKey: .content)
            self.toolNames = try container.decodeNullableIfPresent([String].self, forKey: .toolNames)
            self.metadata = try container.decodeNullableIfPresent([String: JSONValue].self, forKey: .metadata)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.name, forKey: .name)
            try container.encodeIfPresent(self.description, forKey: .description)
            try container.encodeIfPresent(self.content, forKey: .content)
            try container.encodeNullableIfPresent(self.toolNames, forKey: .toolNames)
            try container.encodeNullableIfPresent(self.metadata, forKey: .metadata)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case name
            case description
            case content
            case toolNames
            case metadata
        }
    }
}