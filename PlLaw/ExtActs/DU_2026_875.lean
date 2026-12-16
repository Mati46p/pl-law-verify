import PlLaw.Ext

/-! DU/2026/875: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2026_875
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1984/268" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/504" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/1385" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2023/1285" => .obowiazujacy
  | "DU/2024/1572" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1982/230"⟩, ⟨1, "DU/1984/268"⟩, ⟨4, "DU/1995/78"⟩, ⟨5, "DU/1997/602"⟩, ⟨9, "DU/1997/741"⟩, ⟨10, "DU/1997/926"⟩, ⟨11, "DU/2001/1371"⟩, ⟨12, "DU/2003/1568"⟩, ⟨12, "DU/1960/168"⟩, ⟨13, "DU/2006/1635"⟩, ⟨14, "DU/2008/1227"⟩, ⟨22, "DU/2009/504"⟩, ⟨32, "DU/2011/1175"⟩, ⟨45, "DU/2011/1385"⟩, ⟨45, "DU/1997/926"⟩, ⟨46, "DU/2013/21"⟩, ⟨47, "DU/2018/723"⟩, ⟨52, "DU/2023/1285"⟩, ⟨59, "DU/2024/1572"⟩, ⟨59, "DU/1997/926"⟩, ⟨83, "DU/1982/230"⟩, ⟨83, "DU/1997/602"⟩, ⟨83, "DU/2003/1568"⟩, ⟨83, "DU/2009/504"⟩, ⟨83, "DU/2013/21"⟩, ⟨83, "DU/2024/1572"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2026_875
