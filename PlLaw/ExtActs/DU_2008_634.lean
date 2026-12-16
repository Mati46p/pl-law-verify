import PlLaw.Ext

/-! DU/2008/634: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2008_634
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1994/2" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/1206" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2004/386" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2005/2104" => .uchylony
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2007/427" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1241" => .obowiazujacy
  | "DU/2015/349" => .obowiazujacy
  | "DU/2018/2073" => .obowiazujacy
  | "DU/2018/2212" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2023/412" => .obowiazujacy
  | "DU/2023/588" => .obowiazujacy
  | "DU/2025/1795" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨15, "DU/2018/2073"⟩, ⟨33, "DU/2023/588"⟩, ⟨38, "DU/2003/873"⟩, ⟨40, "DU/2006/1658"⟩, ⟨41, "DU/2006/1658"⟩, ⟨42, "DU/2003/873"⟩, ⟨43, "DU/2003/873"⟩, ⟨43, "DU/2006/1658"⟩, ⟨47, "DU/2004/1206"⟩, ⟨70, "DU/2018/2212"⟩, ⟨91, "DU/2004/386"⟩, ⟨107, "DU/1997/926"⟩, ⟨108, "DU/1997/926"⟩, ⟨109, "DU/1966/151"⟩, ⟨168, "DU/1974/141"⟩, ⟨172, "DU/1960/168"⟩, ⟨181, "DU/1960/168"⟩, ⟨206, "DU/2005/565"⟩, ⟨212, "DU/2023/412"⟩, ⟨213, "DU/2023/412"⟩, ⟨218, "DU/2005/565"⟩, ⟨229, "DU/2023/412"⟩, ⟨229, "DU/2020/2320"⟩, ⟨231, "DU/2023/412"⟩, ⟨234, "DU/2006/1658"⟩, ⟨245, "DU/2025/620"⟩, ⟨247, "DU/2008/1505"⟩, ⟨249, "DU/2001/1198"⟩, ⟨318, "DU/2009/1240"⟩, ⟨322, "DU/2009/1240"⟩, ⟨384, "DU/1991/24"⟩, ⟨385, "DU/1998/1118"⟩, ⟨414, "DU/2004/1291"⟩, ⟨431, "DU/1964/93"⟩, ⟨455, "DU/2007/427"⟩, ⟨455, "DU/2015/349"⟩, ⟨457, "DU/1997/926"⟩, ⟨459, "DU/1997/926"⟩, ⟨460, "DU/1997/926"⟩, ⟨461, "DU/1966/151"⟩, ⟨464, "DU/1966/151"⟩, ⟨477, "DU/1964/296"⟩, ⟨486, "DU/2005/1539"⟩, ⟨487, "DU/1997/939"⟩, ⟨508, "DU/2004/1291"⟩, ⟨515, "DU/1964/93"⟩, ⟨525, "DU/1964/296"⟩, ⟨526, "DU/1964/296"⟩, ⟨536, "DU/2025/1795"⟩, ⟨539, "DU/2009/1241"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨517, "DU/2005/2104"⟩, ⟨530, "DU/1994/2"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2008_634
