import PlLaw.Ext

/-! DU/2021/180: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_180
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2020/1610" => .obowiazujacy
  | "DU/2020/1842" => .uchylony
  | "DU/2020/1845" => .uchylony
  | "DU/2020/2112" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/2401" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2020/848" => .uchylony
  | "DU/2021/159" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2020/1610"⟩, ⟨0, "DU/2020/2112"⟩, ⟨0, "DU/2020/2320"⟩, ⟨0, "DU/2010/523"⟩, ⟨3, "DU/2020/2112"⟩, ⟨3, "DU/2020/2401"⟩, ⟨3, "DU/2021/159"⟩, ⟨3, "DU/2008/1570"⟩, ⟨6, "DU/2020/374"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/848"⟩, ⟨3, "DU/2020/1845"⟩, ⟨6, "DU/2020/1842"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_180
