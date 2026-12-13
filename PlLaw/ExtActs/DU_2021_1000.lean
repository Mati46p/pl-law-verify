import PlLaw.Ext

/-! DU/2021/1000: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_1000
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2010/1131" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2020/1546" => .uchylony
  | "DU/2020/1565" => .obowiazujacy
  | "DU/2020/2023" => .obowiazujacy
  | "DU/2020/2369" => .obowiazujacy
  | "DU/2021/510" => .uchylony
  | "DU/2021/694" => .obowiazujacy
  | "DU/2021/72" => .obowiazujacy
  | "DU/2021/816" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2010/1131"⟩, ⟨73, "DU/2020/1565"⟩, ⟨73, "DU/2020/2023"⟩, ⟨73, "DU/2020/2369"⟩, ⟨73, "DU/2021/72"⟩, ⟨73, "DU/2021/694"⟩, ⟨73, "DU/2006/1635"⟩, ⟨74, "DU/2010/1427"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/816"⟩, ⟨73, "DU/2020/1546"⟩, ⟨74, "DU/2021/510"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_1000
