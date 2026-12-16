import PlLaw.Ext

/-! DU/2024/1847: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_1847
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2019/42" => .obowiazujacy
  | "DU/2021/234" => .obowiazujacy
  | "DU/2023/1113" => .obowiazujacy
  | "DU/2023/1762" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2015/478"⟩, ⟨138, "DU/1994/414"⟩, ⟨141, "DU/1997/348"⟩, ⟨149, "DU/2015/478"⟩, ⟨152, "DU/2001/627"⟩, ⟨153, "DU/2019/42"⟩, ⟨180, "DU/2021/234"⟩, ⟨181, "DU/2023/1113"⟩, ⟨182, "DU/2023/1762"⟩, ⟨266, "DU/2019/42"⟩, ⟨269, "DU/2019/42"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_1847
