public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiTemplateSource: Hashable, Sendable, JSON.Coded {
        public let type: Intercom.ApiTemplateSource.TypeValue
        public var id: String
        public var template: Intercom.ApiTemplateSource.Template
        public var createdAt: Int64
        public var latestSync: Intercom.ApiTemplateSource.LatestSync?

        public init(id: String, template: Intercom.ApiTemplateSource.Template, createdAt: Int64, latestSync: Intercom.ApiTemplateSource.LatestSync? = nil) {
            self.id = id
            self.template = template
            self.createdAt = createdAt
            self.latestSync = latestSync
            self.type = .apiTemplateSource
        }

        private init(type: Intercom.ApiTemplateSource.TypeValue, id: String, template: Intercom.ApiTemplateSource.Template, createdAt: Int64, latestSync: Intercom.ApiTemplateSource.LatestSync?) {
            self.type = type
            self.id = id
            self.template = template
            self.createdAt = createdAt
            self.latestSync = latestSync
        }
    }
}

extension Intercom.ApiTemplateSource.TypeValue {
    public var description: String { rawValue }
}

extension Intercom.ApiTemplateSource.Template.Tree.Nodes {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Intercom.ApiTemplateSource.Template.Tree.Paging.Style {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "page_number": .pageNumber
            case "offset": .offset
            case "cursor": .cursor
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pageNumber: "page_number"
        case .offset: "offset"
        case .cursor: "cursor"
        case .other(let value): value
        }
    }
}

extension Intercom.ApiTemplateSource.Template.Tree.Paging.PageCount {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Intercom.ApiTemplateSource.Template.Tree.Paging.Total {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Intercom.ApiTemplateSource.Template.Tree.Paging.NextCursor {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Intercom.ApiTemplateSource.Template.Tree.Paging {
    public enum Style: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pageNumber
        case offset
        case cursor
        case other(String)
    }
}

extension Intercom.ApiTemplateSource.Template.Tree.Paging {
    public enum PageCount: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension Intercom.ApiTemplateSource.Template.Tree.Paging {
    public enum Total: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension Intercom.ApiTemplateSource.Template.Tree.Paging {
    public enum NextCursor: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension Intercom.ApiTemplateSource.Template.Tree.ChildCalls.Nodes {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Intercom.ApiTemplateSource.Template.Tree.ChildCalls.NodeValues {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Intercom.ApiTemplateSource.Template.Tree.ChildCalls.Paging.Style {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "page_number": .pageNumber
            case "offset": .offset
            case "cursor": .cursor
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pageNumber: "page_number"
        case .offset: "offset"
        case .cursor: "cursor"
        case .other(let value): value
        }
    }
}

extension Intercom.ApiTemplateSource.Template.Tree.ChildCalls.Paging.PageCount {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Intercom.ApiTemplateSource.Template.Tree.ChildCalls.Paging.Total {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Intercom.ApiTemplateSource.Template.Tree.ChildCalls.Paging.NextCursor {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Intercom.ApiTemplateSource.Template.Tree.ChildCalls.Paging {
    public enum Style: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pageNumber
        case offset
        case cursor
        case other(String)
    }
}

extension Intercom.ApiTemplateSource.Template.Tree.ChildCalls.Paging {
    public enum PageCount: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension Intercom.ApiTemplateSource.Template.Tree.ChildCalls.Paging {
    public enum Total: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension Intercom.ApiTemplateSource.Template.Tree.ChildCalls.Paging {
    public enum NextCursor: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension Intercom.ApiTemplateSource.Template.Tree.ChildCalls {
    public enum Nodes: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension Intercom.ApiTemplateSource.Template.Tree.ChildCalls {
    public enum NodeValues: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension Intercom.ApiTemplateSource.Template.Tree.ChildCalls {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Paging: Hashable, Sendable, JSON.Coded {
        public var style: Intercom.ApiTemplateSource.Template.Tree.ChildCalls.Paging.Style
        public var param: String
        public var pageCount: [Intercom.ApiTemplateSource.Template.Tree.ChildCalls.Paging.PageCount]?
        public var total: [Intercom.ApiTemplateSource.Template.Tree.ChildCalls.Paging.Total]?
        public var nextCursor: [Intercom.ApiTemplateSource.Template.Tree.ChildCalls.Paging.NextCursor]?

        public init(
            style: Intercom.ApiTemplateSource.Template.Tree.ChildCalls.Paging.Style,
            param: String,
            pageCount: [Intercom.ApiTemplateSource.Template.Tree.ChildCalls.Paging.PageCount]? = nil,
            total: [Intercom.ApiTemplateSource.Template.Tree.ChildCalls.Paging.Total]? = nil,
            nextCursor: [Intercom.ApiTemplateSource.Template.Tree.ChildCalls.Paging.NextCursor]? = nil
        ) {
            self.style = style
            self.param = param
            self.pageCount = pageCount
            self.total = total
            self.nextCursor = nextCursor
        }
    }
}

extension Intercom.ApiTemplateSource.Template.Tree {
    public enum Nodes: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension Intercom.ApiTemplateSource.Template.Tree {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Paging: Hashable, Sendable, JSON.Coded {
        public var style: Intercom.ApiTemplateSource.Template.Tree.Paging.Style
        public var param: String
        public var pageCount: [Intercom.ApiTemplateSource.Template.Tree.Paging.PageCount]?
        public var total: [Intercom.ApiTemplateSource.Template.Tree.Paging.Total]?
        public var nextCursor: [Intercom.ApiTemplateSource.Template.Tree.Paging.NextCursor]?

        public init(
            style: Intercom.ApiTemplateSource.Template.Tree.Paging.Style,
            param: String,
            pageCount: [Intercom.ApiTemplateSource.Template.Tree.Paging.PageCount]? = nil,
            total: [Intercom.ApiTemplateSource.Template.Tree.Paging.Total]? = nil,
            nextCursor: [Intercom.ApiTemplateSource.Template.Tree.Paging.NextCursor]? = nil
        ) {
            self.style = style
            self.param = param
            self.pageCount = pageCount
            self.total = total
            self.nextCursor = nextCursor
        }
    }
}

extension Intercom.ApiTemplateSource.Template.Tree {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChildCalls: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var nodes: [Intercom.ApiTemplateSource.Template.Tree.ChildCalls.Nodes]
        public var query: [String: String]?
        public var nodeValues: [String: [Intercom.ApiTemplateSource.Template.Tree.ChildCalls.NodeValues]]?
        public var paging: Intercom.ApiTemplateSource.Template.Tree.ChildCalls.Paging?

        public init(
            path: String,
            nodes: [Intercom.ApiTemplateSource.Template.Tree.ChildCalls.Nodes],
            query: [String: String]? = nil,
            nodeValues: [String: [Intercom.ApiTemplateSource.Template.Tree.ChildCalls.NodeValues]]? = nil,
            paging: Intercom.ApiTemplateSource.Template.Tree.ChildCalls.Paging? = nil
        ) {
            self.path = path
            self.nodes = nodes
            self.query = query
            self.nodeValues = nodeValues
            self.paging = paging
        }
    }
}

extension Intercom.ApiTemplateSource.Template.Item.NodeValues {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Intercom.ApiTemplateSource.Template.Item {
    public enum NodeValues: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension Intercom.ApiTemplateSource.Template.Mapping.Id {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Intercom.ApiTemplateSource.Template.Mapping.Title {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Intercom.ApiTemplateSource.Template.Mapping.Body {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Intercom.ApiTemplateSource.Template.Mapping.UpdatedAt {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Intercom.ApiTemplateSource.Template.Mapping.ItemId {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Intercom.ApiTemplateSource.Template.Mapping {
    public enum Id: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension Intercom.ApiTemplateSource.Template.Mapping {
    public enum Title: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension Intercom.ApiTemplateSource.Template.Mapping {
    public enum Body: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension Intercom.ApiTemplateSource.Template.Mapping {
    public enum UpdatedAt: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension Intercom.ApiTemplateSource.Template.Mapping {
    public enum ItemId: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension Intercom.ApiTemplateSource.Template.BodyFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "html": .html
            case "markdown": .markdown
            case "plain_text": .plainText
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .html: "html"
        case .markdown: "markdown"
        case .plainText: "plain_text"
        case .other(let value): value
        }
    }
}

extension Intercom.ApiTemplateSource.Template {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Auth: Hashable, Sendable, JSON.Coded {
        public var header: String
        public var value: String

        public init(header: String, value: String) {
            self.header = header
            self.value = value
        }
    }
}

extension Intercom.ApiTemplateSource.Template {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tree: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var nodes: [Intercom.ApiTemplateSource.Template.Tree.Nodes]
        public var query: [String: String]?
        public var paging: Intercom.ApiTemplateSource.Template.Tree.Paging?
        public var children: String?
        public var childCalls: [Intercom.ApiTemplateSource.Template.Tree.ChildCalls]?
        public var contentIf: [JSON]?
        public var folderIf: [JSON]?
        public var folderIfHasChildren: Bool?

        public init(
            path: String,
            nodes: [Intercom.ApiTemplateSource.Template.Tree.Nodes],
            query: [String: String]? = nil,
            paging: Intercom.ApiTemplateSource.Template.Tree.Paging? = nil,
            children: String? = nil,
            childCalls: [Intercom.ApiTemplateSource.Template.Tree.ChildCalls]? = nil,
            contentIf: [JSON]? = nil,
            folderIf: [JSON]? = nil,
            folderIfHasChildren: Bool? = nil
        ) {
            self.path = path
            self.nodes = nodes
            self.query = query
            self.paging = paging
            self.children = children
            self.childCalls = childCalls
            self.contentIf = contentIf
            self.folderIf = folderIf
            self.folderIfHasChildren = folderIfHasChildren
        }
    }
}

extension Intercom.ApiTemplateSource.Template {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Item: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var query: [String: String]?
        public var nodeValues: [String: [Intercom.ApiTemplateSource.Template.Item.NodeValues]]?

        public init(path: String, query: [String: String]? = nil, nodeValues: [String: [Intercom.ApiTemplateSource.Template.Item.NodeValues]]? = nil) {
            self.path = path
            self.query = query
            self.nodeValues = nodeValues
        }
    }
}

extension Intercom.ApiTemplateSource.Template {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mapping: Hashable, Sendable, JSON.Coded {
        public var id: [Intercom.ApiTemplateSource.Template.Mapping.Id]
        public var title: [Intercom.ApiTemplateSource.Template.Mapping.Title]
        public var body: [Intercom.ApiTemplateSource.Template.Mapping.Body]
        public var updatedAt: [Intercom.ApiTemplateSource.Template.Mapping.UpdatedAt]
        public var itemId: [Intercom.ApiTemplateSource.Template.Mapping.ItemId]?

        public init(
            id: [Intercom.ApiTemplateSource.Template.Mapping.Id],
            title: [Intercom.ApiTemplateSource.Template.Mapping.Title],
            body: [Intercom.ApiTemplateSource.Template.Mapping.Body],
            updatedAt: [Intercom.ApiTemplateSource.Template.Mapping.UpdatedAt],
            itemId: [Intercom.ApiTemplateSource.Template.Mapping.ItemId]? = nil
        ) {
            self.id = id
            self.title = title
            self.body = body
            self.updatedAt = updatedAt
            self.itemId = itemId
        }
    }
}

extension Intercom.ApiTemplateSource.Template {
    public enum BodyFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case html
        case markdown
        case plainText
        case other(String)
    }
}

extension Intercom.ApiTemplateSource.LatestSync.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "success": .success
            case "failed": .failed
            case "cancelled": .cancelled
            case "skipped": .skipped
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .success: "success"
        case .failed: "failed"
        case .cancelled: "cancelled"
        case .skipped: "skipped"
        case .other(let value): value
        }
    }
}

extension Intercom.ApiTemplateSource.LatestSync {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case success
        case failed
        case cancelled
        case skipped
        case other(String)
    }
}

extension Intercom.ApiTemplateSource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case apiTemplateSource = "api_template_source"
    }
}

extension Intercom.ApiTemplateSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Template: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var baseUrl: String
        public var tree: Intercom.ApiTemplateSource.Template.Tree
        public var mapping: Intercom.ApiTemplateSource.Template.Mapping
        public var auth: Intercom.ApiTemplateSource.Template.Auth?
        public var item: Intercom.ApiTemplateSource.Template.Item?
        public var bodyFormat: Intercom.ApiTemplateSource.Template.BodyFormat?

        public init(
            name: String,
            baseUrl: String,
            tree: Intercom.ApiTemplateSource.Template.Tree,
            mapping: Intercom.ApiTemplateSource.Template.Mapping,
            auth: Intercom.ApiTemplateSource.Template.Auth? = nil,
            item: Intercom.ApiTemplateSource.Template.Item? = nil,
            bodyFormat: Intercom.ApiTemplateSource.Template.BodyFormat? = nil
        ) {
            self.name = name
            self.baseUrl = baseUrl
            self.tree = tree
            self.mapping = mapping
            self.auth = auth
            self.item = item
            self.bodyFormat = bodyFormat
        }
    }
}

extension Intercom.ApiTemplateSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LatestSync: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var status: Intercom.ApiTemplateSource.LatestSync.Status?
        public var createdAt: Int64?
        public var updatedAt: Int64?

        public init(id: String? = nil, status: Intercom.ApiTemplateSource.LatestSync.Status? = nil, createdAt: Int64? = nil, updatedAt: Int64? = nil) {
            self.id = id
            self.status = status
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}
