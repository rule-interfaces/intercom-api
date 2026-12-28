public import HTTP
public import HTTP_Router_Interface
public import Interface

extension IntercomContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct News: News.Interface, Sendable {
        public protocol Interface {
            var newsItems: IntercomContracts2.News.NewsItems { get }
            var newsfeeds: IntercomContracts2.News.Newsfeeds { get }
        }
    }
}

extension IntercomContracts2.News: HTTP.Interface {}
