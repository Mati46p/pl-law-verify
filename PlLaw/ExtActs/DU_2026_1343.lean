import PlLaw.Ext

/-! DU/2026/1343: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2026_1343
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/49" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/884" => .obowiazujacy
  | "DU/2001/747" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2009/504" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2013/1635" => .obowiazujacy
  | "DU/2016/862" => .obowiazujacy
  | "DU/2017/2217" => .obowiazujacy
  | "DU/2018/305" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2026/605" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨9, "DU/2004/2135"⟩, ⟨9, "DU/2011/654"⟩, ⟨10, "DU/2004/2135"⟩, ⟨11, "DU/2004/2135"⟩, ⟨12, "DU/2017/2217"⟩, ⟨12, "DU/2004/2135"⟩, ⟨14, "DU/2006/1410"⟩, ⟨16, "DU/2009/504"⟩, ⟨17, "DU/2006/1410"⟩, ⟨23, "DU/2004/2135"⟩, ⟨38, "DU/2011/654"⟩, ⟨38, "DU/2006/1410"⟩, ⟨39, "DU/2013/1635"⟩, ⟨40, "DU/2009/504"⟩, ⟨43, "DU/2008/1570"⟩, ⟨44, "DU/2008/1570"⟩, ⟨48, "DU/2011/657"⟩, ⟨49, "DU/2011/657"⟩, ⟨49, "DU/2008/1570"⟩, ⟨55, "DU/1994/414"⟩, ⟨56, "DU/1994/414"⟩, ⟨61, "DU/1997/884"⟩, ⟨66, "DU/2004/880"⟩, ⟨67, "DU/2004/880"⟩, ⟨71, "DU/1997/553"⟩, ⟨71, "DU/2005/1485"⟩, ⟨72, "DU/2016/862"⟩, ⟨83, "DU/2016/862"⟩, ⟨85, "DU/2001/747"⟩, ⟨86, "DU/1985/49"⟩, ⟨86, "DU/2026/605"⟩, ⟨87, "DU/2001/747"⟩, ⟨88, "DU/2001/747"⟩, ⟨100, "DU/2018/305"⟩, ⟨105, "DU/2022/655"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2026_1343
