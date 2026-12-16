import PlLaw.Ext

/-! DU/2020/1639: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_1639
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2001/804" => .uchylony
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2018/2192" => .obowiazujacy
  | "DU/2020/1262" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2020/374"⟩, ⟨30, "DU/1997/939"⟩, ⟨31, "DU/2003/1152"⟩, ⟨32, "DU/2012/855"⟩, ⟨33, "DU/2011/1175"⟩, ⟨34, "DU/2020/1262"⟩, ⟨37, "DU/1990/179"⟩, ⟨38, "DU/1990/462"⟩, ⟨40, "DU/2018/2192"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨39, "DU/2001/804"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_1639
