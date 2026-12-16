import PlLaw.Ext

/-! DU/2021/931: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_931
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2010/523" => .obowiazujacy
  | "DU/2014/24" => .obowiazujacy
  | "DU/2020/1346" => .uchylony
  | "DU/2020/1610" => .obowiazujacy
  | "DU/2020/2112" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/2400" => .uchylony
  | "DU/2020/848" => .uchylony
  | "DU/2021/180" => .obowiazujacy
  | "DU/2021/464" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2014/24"⟩, ⟨4, "DU/2020/1610"⟩, ⟨4, "DU/2020/2112"⟩, ⟨4, "DU/2020/2320"⟩, ⟨4, "DU/2021/180"⟩, ⟨4, "DU/2021/464"⟩, ⟨4, "DU/2010/523"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/1346"⟩, ⟨0, "DU/2020/2400"⟩, ⟨4, "DU/2020/848"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_931
