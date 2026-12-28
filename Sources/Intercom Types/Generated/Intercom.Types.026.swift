import Coder_Macros
public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupTranslatedContent: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var ar: Intercom.GroupContent?
        public var bg: Intercom.GroupContent?
        public var bs: Intercom.GroupContent?
        public var ca: Intercom.GroupContent?
        public var cs: Intercom.GroupContent?
        public var da: Intercom.GroupContent?
        public var de: Intercom.GroupContent?
        public var el: Intercom.GroupContent?
        public var en: Intercom.GroupContent?
        public var es: Intercom.GroupContent?
        public var et: Intercom.GroupContent?
        public var fi: Intercom.GroupContent?
        public var fr: Intercom.GroupContent?
        public var he: Intercom.GroupContent?
        public var hr: Intercom.GroupContent?
        public var hu: Intercom.GroupContent?
        public var id: Intercom.GroupContent?
        public var it: Intercom.GroupContent?
        public var ja: Intercom.GroupContent?
        public var ko: Intercom.GroupContent?
        public var lt: Intercom.GroupContent?
        public var lv: Intercom.GroupContent?
        public var mn: Intercom.GroupContent?
        public var nb: Intercom.GroupContent?
        public var nl: Intercom.GroupContent?
        public var pl: Intercom.GroupContent?
        public var pt: Intercom.GroupContent?
        public var ro: Intercom.GroupContent?
        public var ru: Intercom.GroupContent?
        public var sl: Intercom.GroupContent?
        public var sr: Intercom.GroupContent?
        public var sv: Intercom.GroupContent?
        public var tr: Intercom.GroupContent?
        public var vi: Intercom.GroupContent?
        @Named("pt-BR")
        public var ptBr: Intercom.GroupContent?
        @Named("zh-CN")
        public var zhCn: Intercom.GroupContent?
        @Named("zh-TW")
        public var zhTw: Intercom.GroupContent?

        @inline(never)
        public init(
            type: String? = nil,
            ar: Intercom.GroupContent? = nil,
            bg: Intercom.GroupContent? = nil,
            bs: Intercom.GroupContent? = nil,
            ca: Intercom.GroupContent? = nil,
            cs: Intercom.GroupContent? = nil,
            da: Intercom.GroupContent? = nil,
            de: Intercom.GroupContent? = nil,
            el: Intercom.GroupContent? = nil,
            en: Intercom.GroupContent? = nil,
            es: Intercom.GroupContent? = nil,
            et: Intercom.GroupContent? = nil,
            fi: Intercom.GroupContent? = nil,
            fr: Intercom.GroupContent? = nil,
            he: Intercom.GroupContent? = nil,
            hr: Intercom.GroupContent? = nil,
            hu: Intercom.GroupContent? = nil,
            id: Intercom.GroupContent? = nil,
            it: Intercom.GroupContent? = nil,
            ja: Intercom.GroupContent? = nil,
            ko: Intercom.GroupContent? = nil,
            lt: Intercom.GroupContent? = nil,
            lv: Intercom.GroupContent? = nil,
            mn: Intercom.GroupContent? = nil,
            nb: Intercom.GroupContent? = nil,
            nl: Intercom.GroupContent? = nil,
            pl: Intercom.GroupContent? = nil,
            pt: Intercom.GroupContent? = nil,
            ro: Intercom.GroupContent? = nil,
            ru: Intercom.GroupContent? = nil,
            sl: Intercom.GroupContent? = nil,
            sr: Intercom.GroupContent? = nil,
            sv: Intercom.GroupContent? = nil,
            tr: Intercom.GroupContent? = nil,
            vi: Intercom.GroupContent? = nil,
            ptBr: Intercom.GroupContent? = nil,
            zhCn: Intercom.GroupContent? = nil,
            zhTw: Intercom.GroupContent? = nil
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
