import PlLaw.Ext

/-! DU/2026/791: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2026_791
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/152" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | "DU/2017/2217" => .obowiazujacy
  | "DU/2020/1291" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/152"⟩, ⟨27, "DU/2001/1381"⟩, ⟨30, "DU/2004/2135"⟩, ⟨39, "DU/2009/417"⟩, ⟨43, "DU/2008/1570"⟩, ⟨44, "DU/2011/657"⟩, ⟨63, "DU/1997/152"⟩, ⟨63, "DU/2011/1039"⟩, ⟨109, "DU/2011/696"⟩, ⟨109, "DU/2011/657"⟩, ⟨110, "DU/2017/2217"⟩, ⟨112, "DU/2020/1291"⟩, ⟨113, "DU/2020/1291"⟩, ⟨127, "DU/1997/152"⟩, ⟨127, "DU/2009/417"⟩, ⟨127, "DU/2011/696"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2026_791
