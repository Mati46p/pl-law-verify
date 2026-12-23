import PlLaw.Ext

/-! DU/1982/214: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1982_214
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1981/101" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨39, "DU/2008/1505"⟩, ⟨49, "DU/2008/1505"⟩, ⟨54, "DU/2006/1592"⟩, ⟨55, "DU/2006/1592"⟩, ⟨96, "DU/1974/141"⟩, ⟨100, "DU/1998/1118"⟩, ⟨100, "DU/2025/620"⟩, ⟨107, "DU/1974/141"⟩, ⟨109, "DU/1974/141"⟩, ⟨143, "DU/2000/306"⟩, ⟨167, "DU/1998/1118"⟩, ⟨192, "DU/1974/141"⟩, ⟨264, "DU/1964/296"⟩, ⟨276, "DU/1974/141"⟩, ⟨290, "DU/1981/101"⟩, ⟨296, "DU/1974/141"⟩, ⟨327, "DU/1982/19"⟩, ⟨330, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1982_214
