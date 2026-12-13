import PlLaw.Ext

/-! DU/2001/476: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_476
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1956/254" => .uchylony
  | "DU/1963/328" => .uchylony
  | "DU/1974/85" => .uchylony
  | "DU/1984/174" => .uchylony
  | "DU/1986/180" => .uchylony
  | "DU/1988/132" => .obowiazujacy
  | "DU/1989/154" => .obowiazujacy
  | "DU/1989/192" => .obowiazujacy
  | "DU/1990/198" => .obowiazujacy
  | "DU/1995/417" => .obowiazujacy
  | "DU/1997/733" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/716" => .obowiazujacy
  | "DU/1998/757" => .obowiazujacy
  | "DU/1999/1227" => .obowiazujacy
  | "DU/1999/532" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1989/192"⟩, ⟨0, "DU/1990/198"⟩, ⟨0, "DU/1997/733"⟩, ⟨0, "DU/1998/668"⟩, ⟨0, "DU/1999/1227"⟩, ⟨18, "DU/1997/733"⟩, ⟨18, "DU/1998/716"⟩, ⟨18, "DU/1999/1227"⟩, ⟨19, "DU/1988/132"⟩, ⟨19, "DU/1989/154"⟩, ⟨19, "DU/1990/198"⟩, ⟨19, "DU/1995/417"⟩, ⟨19, "DU/1998/757"⟩, ⟨19, "DU/1999/532"⟩, ⟨22, "DU/1998/668"⟩, ⟨22, "DU/1998/757"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1984/174"⟩, ⟨0, "DU/1974/85"⟩, ⟨19, "DU/1986/180"⟩, ⟨22, "DU/1963/328"⟩, ⟨22, "DU/1956/254"⟩, ⟨25, "DU/1974/85"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_476
