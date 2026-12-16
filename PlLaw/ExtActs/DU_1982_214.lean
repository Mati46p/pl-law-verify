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
  | "DU/1990/123" => .uchylony
  | "DU/1996/461" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/631" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2025/39" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | "DU/2025/820" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨38, "DU/2008/1505"⟩, ⟨48, "DU/2008/1505"⟩, ⟨53, "DU/2006/1592"⟩, ⟨54, "DU/2006/1592"⟩, ⟨95, "DU/1974/141"⟩, ⟨99, "DU/1998/1118"⟩, ⟨99, "DU/2025/620"⟩, ⟨106, "DU/1974/141"⟩, ⟨108, "DU/1974/141"⟩, ⟨142, "DU/2000/306"⟩, ⟨166, "DU/1998/1118"⟩, ⟨191, "DU/1974/141"⟩, ⟨262, "DU/1964/296"⟩, ⟨274, "DU/1974/141"⟩, ⟨288, "DU/1981/101"⟩, ⟨295, "DU/1974/141"⟩, ⟨326, "DU/1982/19"⟩, ⟨329, "DU/1974/141"⟩, ⟨331, "DU/2025/39"⟩, ⟨332, "DU/2025/820"⟩, ⟨333, "DU/1996/461"⟩, ⟨334, "DU/2025/620"⟩, ⟨337, "DU/1998/631"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨337, "DU/1990/123"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1982_214
