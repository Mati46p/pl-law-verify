import PlLaw.Ext

/-! DU/2003/1303: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_1303
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/938" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/1063" => .uchylony
  | "DU/2000/1252" => .obowiazujacy
  | "DU/2000/648" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/1195" => .obowiazujacy
  | "DU/2001/1784" => .obowiazujacy
  | "DU/2001/64" => .obowiazujacy
  | "DU/2002/1070" => .obowiazujacy
  | "DU/2002/1178" => .obowiazujacy
  | "DU/2002/1824" => .obowiazujacy
  | "DU/2003/594" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2000/1252"⟩, ⟨0, "DU/2001/1195"⟩, ⟨0, "DU/2002/1178"⟩, ⟨0, "DU/2002/1824"⟩, ⟨3, "DU/1997/939"⟩, ⟨45, "DU/1997/938"⟩, ⟨45, "DU/2000/648"⟩, ⟨45, "DU/2000/718"⟩, ⟨45, "DU/2000/1252"⟩, ⟨45, "DU/2001/64"⟩, ⟨45, "DU/2001/1189"⟩, ⟨45, "DU/2001/1784"⟩, ⟨45, "DU/2002/1070"⟩, ⟨45, "DU/2002/1178"⟩, ⟨45, "DU/2003/594"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨45, "DU/1998/1063"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_1303
