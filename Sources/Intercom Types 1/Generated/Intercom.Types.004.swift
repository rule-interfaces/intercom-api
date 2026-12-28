public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiTemplate: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var baseUrl: String
        public var tree: Intercom.ApiTemplate.Tree
        public var mapping: Intercom.ApiTemplate.Mapping
        public var auth: Intercom.ApiTemplate.Auth?
        public var item: Intercom.ApiTemplate.Item?
        public var bodyFormat: Intercom.ApiTemplate.BodyFormat?

        public init(
            name: String,
            baseUrl: String,
            tree: Intercom.ApiTemplate.Tree,
            mapping: Intercom.ApiTemplate.Mapping,
            auth: Intercom.ApiTemplate.Auth? = nil,
            item: Intercom.ApiTemplate.Item? = nil,
            bodyFormat: Intercom.ApiTemplate.BodyFormat? = nil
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

extension Intercom.ApiTemplate.Tree.Nodes {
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

extension Intercom.ApiTemplate.Tree.Paging.Style {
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

extension Intercom.ApiTemplate.Tree.Paging.PageCount {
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

extension Intercom.ApiTemplate.Tree.Paging.Total {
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

extension Intercom.ApiTemplate.Tree.Paging.NextCursor {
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

extension Intercom.ApiTemplate.Tree.Paging {
    public enum Style: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pageNumber
        case offset
        case cursor
        case other(String)
    }
}

extension Intercom.ApiTemplate.Tree.Paging {
    public enum PageCount: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension Intercom.ApiTemplate.Tree.Paging {
    public enum Total: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension Intercom.ApiTemplate.Tree.Paging {
    public enum NextCursor: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension Intercom.ApiTemplate.Tree.ChildCalls.Nodes {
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

extension Intercom.ApiTemplate.Tree.ChildCalls.NodeValues {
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

extension Intercom.ApiTemplate.Tree.ChildCalls.Paging.Style {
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

extension Intercom.ApiTemplate.Tree.ChildCalls.Paging.PageCount {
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

extension Intercom.ApiTemplate.Tree.ChildCalls.Paging.Total {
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

extension Intercom.ApiTemplate.Tree.ChildCalls.Paging.NextCursor {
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

extension Intercom.ApiTemplate.Tree.ChildCalls.Paging {
    public enum Style: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pageNumber
        case offset
        case cursor
        case other(String)
    }
}

extension Intercom.ApiTemplate.Tree.ChildCalls.Paging {
    public enum PageCount: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension Intercom.ApiTemplate.Tree.ChildCalls.Paging {
    public enum Total: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension Intercom.ApiTemplate.Tree.ChildCalls.Paging {
    public enum NextCursor: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension Intercom.ApiTemplate.Tree.ChildCalls {
    public enum Nodes: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension Intercom.ApiTemplate.Tree.ChildCalls {
    public enum NodeValues: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension Intercom.ApiTemplate.Tree.ChildCalls {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Paging: Hashable, Sendable, JSON.Coded {
        public var style: Intercom.ApiTemplate.Tree.ChildCalls.Paging.Style
        public var param: String
        public var pageCount: [Intercom.ApiTemplate.Tree.ChildCalls.Paging.PageCount]?
        public var total: [Intercom.ApiTemplate.Tree.ChildCalls.Paging.Total]?
        public var nextCursor: [Intercom.ApiTemplate.Tree.ChildCalls.Paging.NextCursor]?

        public init(
            style: Intercom.ApiTemplate.Tree.ChildCalls.Paging.Style,
            param: String,
            pageCount: [Intercom.ApiTemplate.Tree.ChildCalls.Paging.PageCount]? = nil,
            total: [Intercom.ApiTemplate.Tree.ChildCalls.Paging.Total]? = nil,
            nextCursor: [Intercom.ApiTemplate.Tree.ChildCalls.Paging.NextCursor]? = nil
        ) {
            self.style = style
            self.param = param
            self.pageCount = pageCount
            self.total = total
            self.nextCursor = nextCursor
        }
    }
}

extension Intercom.ApiTemplate.Tree {
    public enum Nodes: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension Intercom.ApiTemplate.Tree {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Paging: Hashable, Sendable, JSON.Coded {
        public var style: Intercom.ApiTemplate.Tree.Paging.Style
        public var param: String
        public var pageCount: [Intercom.ApiTemplate.Tree.Paging.PageCount]?
        public var total: [Intercom.ApiTemplate.Tree.Paging.Total]?
        public var nextCursor: [Intercom.ApiTemplate.Tree.Paging.NextCursor]?

        public init(
            style: Intercom.ApiTemplate.Tree.Paging.Style,
            param: String,
            pageCount: [Intercom.ApiTemplate.Tree.Paging.PageCount]? = nil,
            total: [Intercom.ApiTemplate.Tree.Paging.Total]? = nil,
            nextCursor: [Intercom.ApiTemplate.Tree.Paging.NextCursor]? = nil
        ) {
            self.style = style
            self.param = param
            self.pageCount = pageCount
            self.total = total
            self.nextCursor = nextCursor
        }
    }
}

extension Intercom.ApiTemplate.Tree {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChildCalls: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var nodes: [Intercom.ApiTemplate.Tree.ChildCalls.Nodes]
        public var query: [String: String]?
        public var nodeValues: [String: [Intercom.ApiTemplate.Tree.ChildCalls.NodeValues]]?
        public var paging: Intercom.ApiTemplate.Tree.ChildCalls.Paging?

        public init(
            path: String,
            nodes: [Intercom.ApiTemplate.Tree.ChildCalls.Nodes],
            query: [String: String]? = nil,
            nodeValues: [String: [Intercom.ApiTemplate.Tree.ChildCalls.NodeValues]]? = nil,
            paging: Intercom.ApiTemplate.Tree.ChildCalls.Paging? = nil
        ) {
            self.path = path
            self.nodes = nodes
            self.query = query
            self.nodeValues = nodeValues
            self.paging = paging
        }
    }
}

extension Intercom.ApiTemplate.Item.NodeValues {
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

extension Intercom.ApiTemplate.Item {
    public enum NodeValues: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension Intercom.ApiTemplate.Mapping.Id {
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

extension Intercom.ApiTemplate.Mapping.Title {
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

extension Intercom.ApiTemplate.Mapping.Body {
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

extension Intercom.ApiTemplate.Mapping.UpdatedAt {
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

extension Intercom.ApiTemplate.Mapping.ItemId {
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

extension Intercom.ApiTemplate.Mapping {
    public enum Id: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension Intercom.ApiTemplate.Mapping {
    public enum Title: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension Intercom.ApiTemplate.Mapping {
    public enum Body: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension Intercom.ApiTemplate.Mapping {
    public enum UpdatedAt: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension Intercom.ApiTemplate.Mapping {
    public enum ItemId: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension Intercom.ApiTemplate.BodyFormat {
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

extension Intercom.ApiTemplate {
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

extension Intercom.ApiTemplate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tree: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var nodes: [Intercom.ApiTemplate.Tree.Nodes]
        public var query: [String: String]?
        public var paging: Intercom.ApiTemplate.Tree.Paging?
        public var children: String?
        public var childCalls: [Intercom.ApiTemplate.Tree.ChildCalls]?
        public var contentIf: [JSON]?
        public var folderIf: [JSON]?
        public var folderIfHasChildren: Bool?

        public init(
            path: String,
            nodes: [Intercom.ApiTemplate.Tree.Nodes],
            query: [String: String]? = nil,
            paging: Intercom.ApiTemplate.Tree.Paging? = nil,
            children: String? = nil,
            childCalls: [Intercom.ApiTemplate.Tree.ChildCalls]? = nil,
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

extension Intercom.ApiTemplate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Item: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var query: [String: String]?
        public var nodeValues: [String: [Intercom.ApiTemplate.Item.NodeValues]]?

        public init(path: String, query: [String: String]? = nil, nodeValues: [String: [Intercom.ApiTemplate.Item.NodeValues]]? = nil) {
            self.path = path
            self.query = query
            self.nodeValues = nodeValues
        }
    }
}

extension Intercom.ApiTemplate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mapping: Hashable, Sendable, JSON.Coded {
        public var id: [Intercom.ApiTemplate.Mapping.Id]
        public var title: [Intercom.ApiTemplate.Mapping.Title]
        public var body: [Intercom.ApiTemplate.Mapping.Body]
        public var updatedAt: [Intercom.ApiTemplate.Mapping.UpdatedAt]
        public var itemId: [Intercom.ApiTemplate.Mapping.ItemId]?

        public init(
            id: [Intercom.ApiTemplate.Mapping.Id],
            title: [Intercom.ApiTemplate.Mapping.Title],
            body: [Intercom.ApiTemplate.Mapping.Body],
            updatedAt: [Intercom.ApiTemplate.Mapping.UpdatedAt],
            itemId: [Intercom.ApiTemplate.Mapping.ItemId]? = nil
        ) {
            self.id = id
            self.title = title
            self.body = body
            self.updatedAt = updatedAt
            self.itemId = itemId
        }
    }
}

extension Intercom.ApiTemplate {
    public enum BodyFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case html
        case markdown
        case plainText
        case other(String)
    }
}
