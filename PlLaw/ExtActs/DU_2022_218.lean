import PlLaw.Ext

/-! DU/2022/218: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_218
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/230" => .obowiazujacy
  | "DU/2003/1143" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2019/1622" => .obowiazujacy
  | "DU/2020/1262" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2003/1143"⟩, ⟨7, "DU/2003/873"⟩, ⟨19, "DU/2003/873"⟩, ⟨22, "DU/2003/873"⟩, ⟨38, "DU/2003/873"⟩, ⟨39, "DU/2003/873"⟩, ⟨67, "DU/1982/230"⟩, ⟨68, "DU/2019/1622"⟩, ⟨71, "DU/2020/374"⟩, ⟨86, "DU/2020/1262"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_218
