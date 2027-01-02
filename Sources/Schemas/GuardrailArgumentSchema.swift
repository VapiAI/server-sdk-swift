import Foundation

public struct GuardrailArgumentSchema: Codable, Hashable, Sendable {
    public let type: GuardrailArgumentSchemaType?
    public let description: String?
    public let title: String?
    public let pattern: String?
    public let format: String?
    public let id: String?
    public let ref: String?
    public let regex: String?
    public let value: String?
    public let target: String?
    public let contentEncoding: String?
    public let contentMediaType: String?
    public let multipleOf: Double?
    public let maximum: Double?
    public let exclusiveMaximum: Double?
    public let minimum: Double?
    public let exclusiveMinimum: Double?
    public let maxLength: Double?
    public let minLength: Double?
    public let maxItems: Double?
    public let minItems: Double?
    public let minContains: Double?
    public let maxContains: Double?
    public let maxProperties: Double?
    public let minProperties: Double?
    public let uniqueItems: Bool?
    public let readOnly: Bool?
    public let writeOnly: Bool?
    public let required: [String]?
    public let properties: [String: GuardrailArgumentSchemaPropertiesValue]?
    public let patternProperties: [String: GuardrailArgumentSchemaPatternPropertiesValue]?
    public let dependentSchemas: [String: GuardrailArgumentSchemaDependentSchemasValue]?
    public let definitions: [String: GuardrailArgumentSchemaDefinitionsValue]?
    public let defs: [String: GuardrailArgumentSchemaDefsValue]?
    public let items: GuardrailArgumentSchemaItems?
    public let contains: GuardrailArgumentSchemaContains?
    public let propertyNames: GuardrailArgumentSchemaPropertyNames?
    public let unevaluatedProperties: GuardrailArgumentSchemaUnevaluatedProperties?
    public let not: GuardrailArgumentSchemaNot?
    public let `if`: GuardrailArgumentSchemaIf?
    public let then: GuardrailArgumentSchemaThen?
    public let `else`: GuardrailArgumentSchemaElse?
    public let additionalProperties: GuardrailArgumentSchemaAdditionalProperties?
    public let prefixItems: [GuardrailArgumentSchemaPrefixItemsItem]?
    public let oneOf: [GuardrailArgumentSchemaOneOfItem]?
    public let anyOf: [GuardrailArgumentSchemaAnyOfItem]?
    public let allOf: [GuardrailArgumentSchemaAllOfItem]?
    public let dependentRequired: [String: [String]]?
    public let const: GuardrailArgumentSchemaConst?
    public let `default`: GuardrailArgumentSchemaDefault?
    public let schema: String?
    public let comment: String?
    public let `enum`: [GuardrailArgumentSchemaEnumItem]?
    public let examples: [GuardrailArgumentSchemaExamplesItem]?
    /// Additional properties that are not explicitly defined in the schema
    public let _additionalProperties: [String: JSONValue]

    public init(
        type: GuardrailArgumentSchemaType? = nil,
        description: String? = nil,
        title: String? = nil,
        pattern: String? = nil,
        format: String? = nil,
        id: String? = nil,
        ref: String? = nil,
        regex: String? = nil,
        value: String? = nil,
        target: String? = nil,
        contentEncoding: String? = nil,
        contentMediaType: String? = nil,
        multipleOf: Double? = nil,
        maximum: Double? = nil,
        exclusiveMaximum: Double? = nil,
        minimum: Double? = nil,
        exclusiveMinimum: Double? = nil,
        maxLength: Double? = nil,
        minLength: Double? = nil,
        maxItems: Double? = nil,
        minItems: Double? = nil,
        minContains: Double? = nil,
        maxContains: Double? = nil,
        maxProperties: Double? = nil,
        minProperties: Double? = nil,
        uniqueItems: Bool? = nil,
        readOnly: Bool? = nil,
        writeOnly: Bool? = nil,
        required: [String]? = nil,
        properties: [String: GuardrailArgumentSchemaPropertiesValue]? = nil,
        patternProperties: [String: GuardrailArgumentSchemaPatternPropertiesValue]? = nil,
        dependentSchemas: [String: GuardrailArgumentSchemaDependentSchemasValue]? = nil,
        definitions: [String: GuardrailArgumentSchemaDefinitionsValue]? = nil,
        defs: [String: GuardrailArgumentSchemaDefsValue]? = nil,
        items: GuardrailArgumentSchemaItems? = nil,
        contains: GuardrailArgumentSchemaContains? = nil,
        propertyNames: GuardrailArgumentSchemaPropertyNames? = nil,
        unevaluatedProperties: GuardrailArgumentSchemaUnevaluatedProperties? = nil,
        not: GuardrailArgumentSchemaNot? = nil,
        if: GuardrailArgumentSchemaIf? = nil,
        then: GuardrailArgumentSchemaThen? = nil,
        else: GuardrailArgumentSchemaElse? = nil,
        additionalProperties: GuardrailArgumentSchemaAdditionalProperties? = nil,
        prefixItems: [GuardrailArgumentSchemaPrefixItemsItem]? = nil,
        oneOf: [GuardrailArgumentSchemaOneOfItem]? = nil,
        anyOf: [GuardrailArgumentSchemaAnyOfItem]? = nil,
        allOf: [GuardrailArgumentSchemaAllOfItem]? = nil,
        dependentRequired: [String: [String]]? = nil,
        const: GuardrailArgumentSchemaConst? = nil,
        default: GuardrailArgumentSchemaDefault? = nil,
        schema: String? = nil,
        comment: String? = nil,
        enum: [GuardrailArgumentSchemaEnumItem]? = nil,
        examples: [GuardrailArgumentSchemaExamplesItem]? = nil,
        _additionalProperties: [String: JSONValue] = .init()
    ) {
        self.type = type
        self.description = description
        self.title = title
        self.pattern = pattern
        self.format = format
        self.id = id
        self.ref = ref
        self.regex = regex
        self.value = value
        self.target = target
        self.contentEncoding = contentEncoding
        self.contentMediaType = contentMediaType
        self.multipleOf = multipleOf
        self.maximum = maximum
        self.exclusiveMaximum = exclusiveMaximum
        self.minimum = minimum
        self.exclusiveMinimum = exclusiveMinimum
        self.maxLength = maxLength
        self.minLength = minLength
        self.maxItems = maxItems
        self.minItems = minItems
        self.minContains = minContains
        self.maxContains = maxContains
        self.maxProperties = maxProperties
        self.minProperties = minProperties
        self.uniqueItems = uniqueItems
        self.readOnly = readOnly
        self.writeOnly = writeOnly
        self.required = required
        self.properties = properties
        self.patternProperties = patternProperties
        self.dependentSchemas = dependentSchemas
        self.definitions = definitions
        self.defs = defs
        self.items = items
        self.contains = contains
        self.propertyNames = propertyNames
        self.unevaluatedProperties = unevaluatedProperties
        self.not = not
        self.if = `if`
        self.then = then
        self.else = `else`
        self.additionalProperties = additionalProperties
        self.prefixItems = prefixItems
        self.oneOf = oneOf
        self.anyOf = anyOf
        self.allOf = allOf
        self.dependentRequired = dependentRequired
        self.const = const
        self.default = `default`
        self.schema = schema
        self.comment = comment
        self.enum = `enum`
        self.examples = examples
        self._additionalProperties = _additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.type = try container.decodeIfPresent(GuardrailArgumentSchemaType.self, forKey: .type)
        self.description = try container.decodeIfPresent(String.self, forKey: .description)
        self.title = try container.decodeIfPresent(String.self, forKey: .title)
        self.pattern = try container.decodeIfPresent(String.self, forKey: .pattern)
        self.format = try container.decodeIfPresent(String.self, forKey: .format)
        self.id = try container.decodeIfPresent(String.self, forKey: .id)
        self.ref = try container.decodeIfPresent(String.self, forKey: .ref)
        self.regex = try container.decodeIfPresent(String.self, forKey: .regex)
        self.value = try container.decodeIfPresent(String.self, forKey: .value)
        self.target = try container.decodeIfPresent(String.self, forKey: .target)
        self.contentEncoding = try container.decodeIfPresent(String.self, forKey: .contentEncoding)
        self.contentMediaType = try container.decodeIfPresent(String.self, forKey: .contentMediaType)
        self.multipleOf = try container.decodeIfPresent(Double.self, forKey: .multipleOf)
        self.maximum = try container.decodeIfPresent(Double.self, forKey: .maximum)
        self.exclusiveMaximum = try container.decodeIfPresent(Double.self, forKey: .exclusiveMaximum)
        self.minimum = try container.decodeIfPresent(Double.self, forKey: .minimum)
        self.exclusiveMinimum = try container.decodeIfPresent(Double.self, forKey: .exclusiveMinimum)
        self.maxLength = try container.decodeIfPresent(Double.self, forKey: .maxLength)
        self.minLength = try container.decodeIfPresent(Double.self, forKey: .minLength)
        self.maxItems = try container.decodeIfPresent(Double.self, forKey: .maxItems)
        self.minItems = try container.decodeIfPresent(Double.self, forKey: .minItems)
        self.minContains = try container.decodeIfPresent(Double.self, forKey: .minContains)
        self.maxContains = try container.decodeIfPresent(Double.self, forKey: .maxContains)
        self.maxProperties = try container.decodeIfPresent(Double.self, forKey: .maxProperties)
        self.minProperties = try container.decodeIfPresent(Double.self, forKey: .minProperties)
        self.uniqueItems = try container.decodeIfPresent(Bool.self, forKey: .uniqueItems)
        self.readOnly = try container.decodeIfPresent(Bool.self, forKey: .readOnly)
        self.writeOnly = try container.decodeIfPresent(Bool.self, forKey: .writeOnly)
        self.required = try container.decodeIfPresent([String].self, forKey: .required)
        self.properties = try container.decodeIfPresent([String: GuardrailArgumentSchemaPropertiesValue].self, forKey: .properties)
        self.patternProperties = try container.decodeIfPresent([String: GuardrailArgumentSchemaPatternPropertiesValue].self, forKey: .patternProperties)
        self.dependentSchemas = try container.decodeIfPresent([String: GuardrailArgumentSchemaDependentSchemasValue].self, forKey: .dependentSchemas)
        self.definitions = try container.decodeIfPresent([String: GuardrailArgumentSchemaDefinitionsValue].self, forKey: .definitions)
        self.defs = try container.decodeIfPresent([String: GuardrailArgumentSchemaDefsValue].self, forKey: .defs)
        self.items = try container.decodeIfPresent(GuardrailArgumentSchemaItems.self, forKey: .items)
        self.contains = try container.decodeIfPresent(GuardrailArgumentSchemaContains.self, forKey: .contains)
        self.propertyNames = try container.decodeIfPresent(GuardrailArgumentSchemaPropertyNames.self, forKey: .propertyNames)
        self.unevaluatedProperties = try container.decodeIfPresent(GuardrailArgumentSchemaUnevaluatedProperties.self, forKey: .unevaluatedProperties)
        self.not = try container.decodeIfPresent(GuardrailArgumentSchemaNot.self, forKey: .not)
        self.if = try container.decodeIfPresent(GuardrailArgumentSchemaIf.self, forKey: .if)
        self.then = try container.decodeIfPresent(GuardrailArgumentSchemaThen.self, forKey: .then)
        self.else = try container.decodeIfPresent(GuardrailArgumentSchemaElse.self, forKey: .else)
        self.additionalProperties = try container.decodeIfPresent(GuardrailArgumentSchemaAdditionalProperties.self, forKey: .additionalProperties)
        self.prefixItems = try container.decodeIfPresent([GuardrailArgumentSchemaPrefixItemsItem].self, forKey: .prefixItems)
        self.oneOf = try container.decodeIfPresent([GuardrailArgumentSchemaOneOfItem].self, forKey: .oneOf)
        self.anyOf = try container.decodeIfPresent([GuardrailArgumentSchemaAnyOfItem].self, forKey: .anyOf)
        self.allOf = try container.decodeIfPresent([GuardrailArgumentSchemaAllOfItem].self, forKey: .allOf)
        self.dependentRequired = try container.decodeIfPresent([String: [String]].self, forKey: .dependentRequired)
        self.const = try container.decodeIfPresent(GuardrailArgumentSchemaConst.self, forKey: .const)
        self.default = try container.decodeIfPresent(GuardrailArgumentSchemaDefault.self, forKey: .default)
        self.schema = try container.decodeIfPresent(String.self, forKey: .schema)
        self.comment = try container.decodeIfPresent(String.self, forKey: .comment)
        self.enum = try container.decodeIfPresent([GuardrailArgumentSchemaEnumItem].self, forKey: .enum)
        self.examples = try container.decodeIfPresent([GuardrailArgumentSchemaExamplesItem].self, forKey: .examples)
        self._additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self._additionalProperties)
        try container.encodeIfPresent(self.type, forKey: .type)
        try container.encodeIfPresent(self.description, forKey: .description)
        try container.encodeIfPresent(self.title, forKey: .title)
        try container.encodeIfPresent(self.pattern, forKey: .pattern)
        try container.encodeIfPresent(self.format, forKey: .format)
        try container.encodeIfPresent(self.id, forKey: .id)
        try container.encodeIfPresent(self.ref, forKey: .ref)
        try container.encodeIfPresent(self.regex, forKey: .regex)
        try container.encodeIfPresent(self.value, forKey: .value)
        try container.encodeIfPresent(self.target, forKey: .target)
        try container.encodeIfPresent(self.contentEncoding, forKey: .contentEncoding)
        try container.encodeIfPresent(self.contentMediaType, forKey: .contentMediaType)
        try container.encodeIfPresent(self.multipleOf, forKey: .multipleOf)
        try container.encodeIfPresent(self.maximum, forKey: .maximum)
        try container.encodeIfPresent(self.exclusiveMaximum, forKey: .exclusiveMaximum)
        try container.encodeIfPresent(self.minimum, forKey: .minimum)
        try container.encodeIfPresent(self.exclusiveMinimum, forKey: .exclusiveMinimum)
        try container.encodeIfPresent(self.maxLength, forKey: .maxLength)
        try container.encodeIfPresent(self.minLength, forKey: .minLength)
        try container.encodeIfPresent(self.maxItems, forKey: .maxItems)
        try container.encodeIfPresent(self.minItems, forKey: .minItems)
        try container.encodeIfPresent(self.minContains, forKey: .minContains)
        try container.encodeIfPresent(self.maxContains, forKey: .maxContains)
        try container.encodeIfPresent(self.maxProperties, forKey: .maxProperties)
        try container.encodeIfPresent(self.minProperties, forKey: .minProperties)
        try container.encodeIfPresent(self.uniqueItems, forKey: .uniqueItems)
        try container.encodeIfPresent(self.readOnly, forKey: .readOnly)
        try container.encodeIfPresent(self.writeOnly, forKey: .writeOnly)
        try container.encodeIfPresent(self.required, forKey: .required)
        try container.encodeIfPresent(self.properties, forKey: .properties)
        try container.encodeIfPresent(self.patternProperties, forKey: .patternProperties)
        try container.encodeIfPresent(self.dependentSchemas, forKey: .dependentSchemas)
        try container.encodeIfPresent(self.definitions, forKey: .definitions)
        try container.encodeIfPresent(self.defs, forKey: .defs)
        try container.encodeIfPresent(self.items, forKey: .items)
        try container.encodeIfPresent(self.contains, forKey: .contains)
        try container.encodeIfPresent(self.propertyNames, forKey: .propertyNames)
        try container.encodeIfPresent(self.unevaluatedProperties, forKey: .unevaluatedProperties)
        try container.encodeIfPresent(self.not, forKey: .not)
        try container.encodeIfPresent(self.if, forKey: .if)
        try container.encodeIfPresent(self.then, forKey: .then)
        try container.encodeIfPresent(self.else, forKey: .else)
        try container.encodeIfPresent(self.additionalProperties, forKey: .additionalProperties)
        try container.encodeIfPresent(self.prefixItems, forKey: .prefixItems)
        try container.encodeIfPresent(self.oneOf, forKey: .oneOf)
        try container.encodeIfPresent(self.anyOf, forKey: .anyOf)
        try container.encodeIfPresent(self.allOf, forKey: .allOf)
        try container.encodeIfPresent(self.dependentRequired, forKey: .dependentRequired)
        try container.encodeIfPresent(self.const, forKey: .const)
        try container.encodeIfPresent(self.default, forKey: .default)
        try container.encodeIfPresent(self.schema, forKey: .schema)
        try container.encodeIfPresent(self.comment, forKey: .comment)
        try container.encodeIfPresent(self.enum, forKey: .enum)
        try container.encodeIfPresent(self.examples, forKey: .examples)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case type
        case description
        case title
        case pattern
        case format
        case id = "$id"
        case ref = "$ref"
        case regex
        case value
        case target
        case contentEncoding
        case contentMediaType
        case multipleOf
        case maximum
        case exclusiveMaximum
        case minimum
        case exclusiveMinimum
        case maxLength
        case minLength
        case maxItems
        case minItems
        case minContains
        case maxContains
        case maxProperties
        case minProperties
        case uniqueItems
        case readOnly
        case writeOnly
        case required
        case properties
        case patternProperties
        case dependentSchemas
        case definitions
        case defs = "$defs"
        case items
        case contains
        case propertyNames
        case unevaluatedProperties
        case not
        case `if`
        case then
        case `else`
        case additionalProperties
        case prefixItems
        case oneOf
        case anyOf
        case allOf
        case dependentRequired
        case const
        case `default`
        case schema = "$schema"
        case comment = "$comment"
        case `enum`
        case examples
    }
}