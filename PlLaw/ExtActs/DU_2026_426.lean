import PlLaw.Ext

/-! DU/2026/426: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2026_426
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1998/887" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2009/100" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2015/1240" => .obowiazujacy
  | "DU/2017/1529" => .obowiazujacy
  | "DU/2021/2490" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2009/1240"⟩, ⟨114, "DU/1998/887"⟩, ⟨115, "DU/2001/627"⟩, ⟨116, "DU/2004/880"⟩, ⟨117, "DU/2009/100"⟩, ⟨118, "DU/2015/1240"⟩, ⟨119, "DU/2017/1529"⟩, ⟨120, "DU/2021/2490"⟩, ⟨121, "DU/2022/655"⟩, ⟨155, "DU/1998/887"⟩, ⟨155, "DU/2015/1240"⟩, ⟨155, "DU/2022/655"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2026_426
