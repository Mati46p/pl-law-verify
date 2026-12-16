import PlLaw.Ext

/-! DU/1974/117: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1974_117
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1967/220" => .uchylony
  | "DU/1998/1117" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2002/1515" => .obowiazujacy
  | "DU/2003/1750" => .uchylony
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2023/658" => .obowiazujacy
  | "DU/2024/1243" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨10, "DU/2023/658"⟩, ⟨91, "DU/2015/1844"⟩, ⟨187, "DU/1998/1117"⟩, ⟨188, "DU/1998/1117"⟩, ⟨204, "DU/2023/658"⟩, ⟨207, "DU/2022/655"⟩, ⟨231, "DU/1998/1118"⟩, ⟨232, "DU/1998/1118"⟩, ⟨266, "DU/1998/1118"⟩, ⟨267, "DU/2002/1515"⟩, ⟨275, "DU/2024/1243"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨152, "DU/1967/220"⟩, ⟨157, "DU/2003/1750"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1974_117
