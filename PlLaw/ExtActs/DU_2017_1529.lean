import PlLaw.Ext

/-! DU/2017/1529: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_1529
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/91" => .obowiazujacy
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2001/906" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2002/1922" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/721" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2006/1844" => .obowiazujacy
  | "DU/2007/1219" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2009/100" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/340" => .obowiazujacy
  | "DU/2009/700" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | "DU/2010/963" => .obowiazujacy
  | "DU/2011/789" => .obowiazujacy
  | "DU/2013/1304" => .obowiazujacy
  | "DU/2015/1265" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2017/820" => .obowiazujacy
  | "DU/2017/990" => .obowiazujacy
  | "DU/2018/1089" => .obowiazujacy
  | "DU/2018/1496" => .uchylony
  | "DU/2019/630" => .obowiazujacy
  | "DU/2021/1551" => .obowiazujacy
  | "DU/2021/223" => .obowiazujacy
  | "DU/2026/39" => .obowiazujacy
  | "DU/2026/426" => .obowiazujacy
  | "DU/2026/986" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨12, "DU/2018/1089"⟩, ⟨18, "DU/1989/163"⟩, ⟨24, "DU/1994/388"⟩, ⟨24, "DU/1994/414"⟩, ⟨32, "DU/1989/163"⟩, ⟨42, "DU/2009/1240"⟩, ⟨46, "DU/2009/1240"⟩, ⟨75, "DU/2006/1844"⟩, ⟨76, "DU/2001/733"⟩, ⟨77, "DU/2003/873"⟩, ⟨79, "DU/1995/654"⟩, ⟨92, "DU/2003/789"⟩, ⟨93, "DU/2003/789"⟩, ⟨106, "DU/1994/414"⟩, ⟨107, "DU/2003/721"⟩, ⟨108, "DU/2003/789"⟩, ⟨109, "DU/2007/1219"⟩, ⟨110, "DU/2008/1227"⟩, ⟨111, "DU/2009/340"⟩, ⟨112, "DU/2009/700"⟩, ⟨113, "DU/2010/675"⟩, ⟨114, "DU/2010/963"⟩, ⟨115, "DU/2011/789"⟩, ⟨116, "DU/2015/1265"⟩, ⟨117, "DU/2017/820"⟩, ⟨118, "DU/2017/990"⟩, ⟨119, "DU/2021/1551"⟩, ⟨121, "DU/2019/630"⟩, ⟨126, "DU/1994/414"⟩, ⟨173, "DU/1960/168"⟩, ⟨173, "DU/2002/1270"⟩, ⟨232, "DU/1991/91"⟩, ⟨277, "DU/1960/168"⟩, ⟨291, "DU/1994/388"⟩, ⟨322, "DU/2016/2259"⟩, ⟨332, "DU/1974/141"⟩, ⟨333, "DU/2000/306"⟩, ⟨368, "DU/2009/100"⟩, ⟨375, "DU/1974/141"⟩, ⟨411, "DU/1964/93"⟩, ⟨413, "DU/1997/679"⟩, ⟨415, "DU/2000/306"⟩, ⟨443, "DU/2010/675"⟩, ⟨451, "DU/1974/141"⟩, ⟨459, "DU/1974/141"⟩, ⟨476, "DU/1964/93"⟩, ⟨487, "DU/1964/93"⟩, ⟨517, "DU/2009/1240"⟩, ⟨528, "DU/1994/591"⟩, ⟨528, "DU/2017/1089"⟩, ⟨549, "DU/2009/1240"⟩, ⟨592, "DU/2002/1922"⟩, ⟨592, "DU/2008/1459"⟩, ⟨600, "DU/2010/963"⟩, ⟨601, "DU/2001/906"⟩, ⟨614, "DU/2021/223"⟩, ⟨643, "DU/1995/654"⟩, ⟨644, "DU/2009/100"⟩, ⟨652, "DU/2021/223"⟩, ⟨653, "DU/2021/223"⟩, ⟨654, "DU/2021/223"⟩, ⟨660, "DU/2010/963"⟩, ⟨661, "DU/2001/906"⟩, ⟨664, "DU/1990/95"⟩, ⟨664, "DU/1998/578"⟩, ⟨664, "DU/1998/576"⟩, ⟨669, "DU/2003/717"⟩, ⟨693, "DU/2013/1304"⟩, ⟨693, "DU/2026/986"⟩, ⟨809, "DU/1997/741"⟩, ⟨815, "DU/1997/741"⟩, ⟨838, "DU/1997/741"⟩, ⟨958, "DU/2026/39"⟩, ⟨961, "DU/2026/426"⟩, ⟨962, "DU/2026/986"⟩, ⟨963, "DU/2001/733"⟩, ⟨964, "DU/1994/414"⟩, ⟨965, "DU/2015/1777"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨120, "DU/2018/1496"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_1529
