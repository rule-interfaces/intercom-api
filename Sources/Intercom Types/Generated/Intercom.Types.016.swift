import Coder_Macros
public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArticleTranslatedContent: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var ar: Intercom.ArticleContent?
        public var bg: Intercom.ArticleContent?
        public var bs: Intercom.ArticleContent?
        public var ca: Intercom.ArticleContent?
        public var cs: Intercom.ArticleContent?
        public var da: Intercom.ArticleContent?
        public var de: Intercom.ArticleContent?
        public var el: Intercom.ArticleContent?
        public var en: Intercom.ArticleContent?
        public var es: Intercom.ArticleContent?
        public var et: Intercom.ArticleContent?
        public var fi: Intercom.ArticleContent?
        public var fr: Intercom.ArticleContent?
        public var he: Intercom.ArticleContent?
        public var hr: Intercom.ArticleContent?
        public var hu: Intercom.ArticleContent?
        public var id: Intercom.ArticleContent?
        public var it: Intercom.ArticleContent?
        public var ja: Intercom.ArticleContent?
        public var ko: Intercom.ArticleContent?
        public var lt: Intercom.ArticleContent?
        public var lv: Intercom.ArticleContent?
        public var mn: Intercom.ArticleContent?
        public var nb: Intercom.ArticleContent?
        public var nl: Intercom.ArticleContent?
        public var pl: Intercom.ArticleContent?
        public var pt: Intercom.ArticleContent?
        public var ro: Intercom.ArticleContent?
        public var ru: Intercom.ArticleContent?
        public var sl: Intercom.ArticleContent?
        public var sr: Intercom.ArticleContent?
        public var sv: Intercom.ArticleContent?
        public var tr: Intercom.ArticleContent?
        public var vi: Intercom.ArticleContent?
        @Named("pt-BR")
        public var ptBr: Intercom.ArticleContent?
        @Named("zh-CN")
        public var zhCn: Intercom.ArticleContent?
        @Named("zh-TW")
        public var zhTw: Intercom.ArticleContent?

        @inline(never)
        public init(
            type: String? = nil,
            ar: Intercom.ArticleContent? = nil,
            bg: Intercom.ArticleContent? = nil,
            bs: Intercom.ArticleContent? = nil,
            ca: Intercom.ArticleContent? = nil,
            cs: Intercom.ArticleContent? = nil,
            da: Intercom.ArticleContent? = nil,
            de: Intercom.ArticleContent? = nil,
            el: Intercom.ArticleContent? = nil,
            en: Intercom.ArticleContent? = nil,
            es: Intercom.ArticleContent? = nil,
            et: Intercom.ArticleContent? = nil,
            fi: Intercom.ArticleContent? = nil,
            fr: Intercom.ArticleContent? = nil,
            he: Intercom.ArticleContent? = nil,
            hr: Intercom.ArticleContent? = nil,
            hu: Intercom.ArticleContent? = nil,
            id: Intercom.ArticleContent? = nil,
            it: Intercom.ArticleContent? = nil,
            ja: Intercom.ArticleContent? = nil,
            ko: Intercom.ArticleContent? = nil,
            lt: Intercom.ArticleContent? = nil,
            lv: Intercom.ArticleContent? = nil,
            mn: Intercom.ArticleContent? = nil,
            nb: Intercom.ArticleContent? = nil,
            nl: Intercom.ArticleContent? = nil,
            pl: Intercom.ArticleContent? = nil,
            pt: Intercom.ArticleContent? = nil,
            ro: Intercom.ArticleContent? = nil,
            ru: Intercom.ArticleContent? = nil,
            sl: Intercom.ArticleContent? = nil,
            sr: Intercom.ArticleContent? = nil,
            sv: Intercom.ArticleContent? = nil,
            tr: Intercom.ArticleContent? = nil,
            vi: Intercom.ArticleContent? = nil,
            ptBr: Intercom.ArticleContent? = nil,
            zhCn: Intercom.ArticleContent? = nil,
            zhTw: Intercom.ArticleContent? = nil
        ) {
            self.type = type
            self.ar = ar
            self.bg = bg
            self.bs = bs
            self.ca = ca
            self.cs = cs
            self.da = da
            self.de = de
            self.el = el
            self.en = en
            self.es = es
            self.et = et
            self.fi = fi
            self.fr = fr
            self.he = he
            self.hr = hr
            self.hu = hu
            self.id = id
            self.it = it
            self.ja = ja
            self.ko = ko
            self.lt = lt
            self.lv = lv
            self.mn = mn
            self.nb = nb
            self.nl = nl
            self.pl = pl
            self.pt = pt
            self.ro = ro
            self.ru = ru
            self.sl = sl
            self.sr = sr
            self.sv = sv
            self.tr = tr
            self.vi = vi
            self.ptBr = ptBr
            self.zhCn = zhCn
            self.zhTw = zhTw
        }
    }
}
