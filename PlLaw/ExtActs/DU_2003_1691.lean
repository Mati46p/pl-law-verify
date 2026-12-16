import PlLaw.Ext

/-! DU/2003/1691: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_1691
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/739" => .uchylony
  | "DU/2000/1118" => .obowiazujacy
  | "DU/2001/1400" => .uchylony
  | "DU/2001/1403" => .uchylony
  | "DU/2001/475" => .uchylony
  | "DU/2002/1180" => .uchylony
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2002/365" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/731" => .obowiazujacy
  | "DU/2002/804" => .obowiazujacy
  | "DU/2002/984" => .uchylony
  | "DU/2003/1175" => .uchylony
  | "DU/2003/1302" => .uchylony
  | "DU/2003/894" => .obowiazujacy
  | "DU/2003/942" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2000/1118"⟩, ⟨0, "DU/2002/1090"⟩, ⟨36, "DU/2002/365"⟩, ⟨36, "DU/2002/676"⟩, ⟨36, "DU/2002/731"⟩, ⟨36, "DU/2002/804"⟩, ⟨36, "DU/2002/1271"⟩, ⟨36, "DU/2003/894"⟩, ⟨36, "DU/2003/942"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2001/475"⟩, ⟨0, "DU/2001/1403"⟩, ⟨0, "DU/2002/984"⟩, ⟨36, "DU/2001/1400"⟩, ⟨36, "DU/2002/1180"⟩, ⟨36, "DU/2003/1302"⟩, ⟨36, "DU/1997/739"⟩, ⟨37, "DU/2003/1175"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_1691
