import PlLaw.Ext

/-! DU/2016/1823: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1823
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/2001/25" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2007/1206" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2012/1059" => .uchylony
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2014/827" => .obowiazujacy
  | "DU/2014/915" => .obowiazujacy
  | "DU/2015/1348" => .obowiazujacy
  | "DU/2015/1618" => .obowiazujacy
  | "DU/2015/1634" => .obowiazujacy
  | "DU/2015/184" => .uchylony
  | "DU/2015/1854" => .obowiazujacy
  | "DU/2016/1059" => .uchylony
  | "DU/2016/1113" => .uchylony
  | "DU/2016/1250" => .obowiazujacy
  | "DU/2016/1489" => .uchylony
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/1727" => .uchylony
  | "DU/2016/174" => .uchylony
  | "DU/2016/1822" => .uchylony
  | "DU/2016/1823" => .obowiazujacy
  | "DU/2016/3" => .uchylony
  | "DU/2016/380" => .uchylony
  | "DU/2016/585" => .obowiazujacy
  | "DU/2016/615" => .obowiazujacy
  | "DU/2016/888" => .obowiazujacy
  | "DU/2016/892" => .uchylony
  | "DU/2016/996" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/2016/585"⟩, ⟨8, "DU/2016/1579"⟩, ⟨8, "DU/1964/93"⟩, ⟨9, "DU/1964/93"⟩, ⟨30, "DU/2014/827"⟩, ⟨30, "DU/2015/1854"⟩, ⟨30, "DU/2016/615"⟩, ⟨30, "DU/2016/1823"⟩, ⟨239, "DU/1964/296"⟩, ⟨244, "DU/1997/348"⟩, ⟨250, "DU/2001/25"⟩, ⟨263, "DU/2003/789"⟩, ⟨269, "DU/2016/1579"⟩, ⟨272, "DU/2016/615"⟩, ⟨272, "DU/2016/888"⟩, ⟨272, "DU/2016/996"⟩, ⟨272, "DU/2006/1119"⟩, ⟨276, "DU/2015/1618"⟩, ⟨276, "DU/2015/1634"⟩, ⟨276, "DU/2007/331"⟩, ⟨279, "DU/2007/1206"⟩, ⟨280, "DU/2016/1250"⟩, ⟨280, "DU/2012/1529"⟩, ⟨283, "DU/2014/915"⟩, ⟨284, "DU/2014/827"⟩, ⟨284, "DU/2015/1854"⟩, ⟨284, "DU/2016/615"⟩, ⟨290, "DU/2015/1348"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨8, "DU/2016/380"⟩, ⟨239, "DU/2016/1822"⟩, ⟨244, "DU/2012/1059"⟩, ⟨250, "DU/2016/1059"⟩, ⟨263, "DU/2016/1727"⟩, ⟨269, "DU/2016/1489"⟩, ⟨269, "DU/2004/1800"⟩, ⟨272, "DU/2016/174"⟩, ⟨276, "DU/2015/184"⟩, ⟨279, "DU/2016/3"⟩, ⟨280, "DU/2016/1113"⟩, ⟨290, "DU/2016/892"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1823
