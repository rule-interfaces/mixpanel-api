public import JSON
public import JSON_Macros

extension Mixpanel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatabricksClusterConfig: Hashable, Sendable, JSON.Coded {
        public var sparkVersion: String?
        public var nodeTypeId: String?
        public var driverNodeTypeId: String?
        public var numWorkers: Int64?
        public var autoscale: Mixpanel.DatabricksClusterConfig.Autoscale?
        public var sparkConf: [String: String]?
        public var sparkEnvVars: [String: String]?
        public var dataSecurityMode: Mixpanel.DatabricksClusterConfig.DataSecurityMode?
        public var singleUserName: String?
        public var customTags: [String: String]?
        public var policyId: String?
        public var instancePoolId: String?
        public var driverInstancePoolId: String?
        public var enableElasticDisk: Bool?
        public var runtimeEngine: Mixpanel.DatabricksClusterConfig.RuntimeEngine?
        public var awsAttributes: JSON?
        public var azureAttributes: JSON?
        public var gcpAttributes: JSON?
        public var initScripts: [JSON]?

        public init(
            sparkVersion: String? = nil,
            nodeTypeId: String? = nil,
            driverNodeTypeId: String? = nil,
            numWorkers: Int64? = nil,
            autoscale: Mixpanel.DatabricksClusterConfig.Autoscale? = nil,
            sparkConf: [String: String]? = nil,
            sparkEnvVars: [String: String]? = nil,
            dataSecurityMode: Mixpanel.DatabricksClusterConfig.DataSecurityMode? = nil,
            singleUserName: String? = nil,
            customTags: [String: String]? = nil,
            policyId: String? = nil,
            instancePoolId: String? = nil,
            driverInstancePoolId: String? = nil,
            enableElasticDisk: Bool? = nil,
            runtimeEngine: Mixpanel.DatabricksClusterConfig.RuntimeEngine? = nil,
            awsAttributes: JSON? = nil,
            azureAttributes: JSON? = nil,
            gcpAttributes: JSON? = nil,
            initScripts: [JSON]? = nil
        ) {
            self.sparkVersion = sparkVersion
            self.nodeTypeId = nodeTypeId
            self.driverNodeTypeId = driverNodeTypeId
            self.numWorkers = numWorkers
            self.autoscale = autoscale
            self.sparkConf = sparkConf
            self.sparkEnvVars = sparkEnvVars
            self.dataSecurityMode = dataSecurityMode
            self.singleUserName = singleUserName
            self.customTags = customTags
            self.policyId = policyId
            self.instancePoolId = instancePoolId
            self.driverInstancePoolId = driverInstancePoolId
            self.enableElasticDisk = enableElasticDisk
            self.runtimeEngine = runtimeEngine
            self.awsAttributes = awsAttributes
            self.azureAttributes = azureAttributes
            self.gcpAttributes = gcpAttributes
            self.initScripts = initScripts
        }
    }
}

extension Mixpanel.DatabricksClusterConfig.DataSecurityMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "USER_ISOLATION": .userIsolation
            case "SINGLE_USER": .singleUser
            case "NONE": .none
            case "LEGACY_TABLE_ACL": .legacyTableAcl
            case "LEGACY_PASSTHROUGH": .legacyPassthrough
            case "LEGACY_SINGLE_USER": .legacySingleUser
            case "LEGACY_SINGLE_USER_STANDARD": .legacySingleUserStandard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .userIsolation: "USER_ISOLATION"
        case .singleUser: "SINGLE_USER"
        case .none: "NONE"
        case .legacyTableAcl: "LEGACY_TABLE_ACL"
        case .legacyPassthrough: "LEGACY_PASSTHROUGH"
        case .legacySingleUser: "LEGACY_SINGLE_USER"
        case .legacySingleUserStandard: "LEGACY_SINGLE_USER_STANDARD"
        case .other(let value): value
        }
    }
}

extension Mixpanel.DatabricksClusterConfig.RuntimeEngine {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STANDARD": .standard
            case "PHOTON": .photon
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "STANDARD"
        case .photon: "PHOTON"
        case .other(let value): value
        }
    }
}

extension Mixpanel.DatabricksClusterConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Autoscale: Hashable, Sendable, JSON.Coded {
        public var minWorkers: Int64?
        public var maxWorkers: Int64?

        public init(minWorkers: Int64? = nil, maxWorkers: Int64? = nil) {
            self.minWorkers = minWorkers
            self.maxWorkers = maxWorkers
        }
    }
}

extension Mixpanel.DatabricksClusterConfig {
    public enum DataSecurityMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case userIsolation
        case singleUser
        case none
        case legacyTableAcl
        case legacyPassthrough
        case legacySingleUser
        case legacySingleUserStandard
        case other(String)
    }
}

extension Mixpanel.DatabricksClusterConfig {
    public enum RuntimeEngine: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case photon
        case other(String)
    }
}
