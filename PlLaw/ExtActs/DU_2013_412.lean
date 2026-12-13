import PlLaw.Ext

/-! DU/2013/412: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2013_412
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/591" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1402" => .uchylony
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2008/956" => .uchylony
  | "DU/2009/115" => .uchylony
  | "DU/2009/712" => .uchylony
  | "DU/2010/666" => .uchylony
  | "DU/2012/350" => .uchylony
  | "DU/2013/235" => .uchylony
  | "DU/2013/330" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨43, "DU/2005/565"⟩, ⟨45, "DU/1994/591"⟩, ⟨60, "DU/2007/331"⟩, ⟨230, "DU/2006/1658"⟩, ⟨236, "DU/2006/1658"⟩, ⟨247, "DU/2006/1658"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨43, "DU/2013/235"⟩, ⟨45, "DU/2013/330"⟩, ⟨180, "DU/2006/1402"⟩, ⟨230, "DU/2009/712"⟩, ⟨255, "DU/2008/956"⟩, ⟨255, "DU/2009/115"⟩, ⟨255, "DU/2010/666"⟩, ⟨255, "DU/2012/350"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2013_412
