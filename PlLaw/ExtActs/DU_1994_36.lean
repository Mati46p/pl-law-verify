import PlLaw.Ext

/-! DU/1994/36: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1994_36
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1972/341" => .uchylony
  | "DU/1990/540" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1117" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/360" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2021/2333" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2023/658" => .obowiazujacy
  | "DU/2024/1243" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨20, "DU/2022/655"⟩, ⟨21, "DU/1998/1118"⟩, ⟨32, "DU/2021/2333"⟩, ⟨33, "DU/2022/655"⟩, ⟨36, "DU/1998/1118"⟩, ⟨42, "DU/1998/887"⟩, ⟨47, "DU/2021/2333"⟩, ⟨49, "DU/1998/1118"⟩, ⟨52, "DU/1998/1118"⟩, ⟨59, "DU/2023/658"⟩, ⟨68, "DU/1960/168"⟩, ⟨169, "DU/2022/655"⟩, ⟨181, "DU/2022/655"⟩, ⟨184, "DU/2022/655"⟩, ⟨258, "DU/1998/1117"⟩, ⟨260, "DU/1998/1117"⟩, ⟨266, "DU/2021/2333"⟩, ⟨275, "DU/1998/1118"⟩, ⟨309, "DU/1964/296"⟩, ⟨313, "DU/2020/2320"⟩, ⟨361, "DU/1998/887"⟩, ⟨362, "DU/1994/214"⟩, ⟨398, "DU/2022/655"⟩, ⟨406, "DU/1998/887"⟩, ⟨407, "DU/1998/887"⟩, ⟨412, "DU/2012/1529"⟩, ⟨449, "DU/1998/887"⟩, ⟨470, "DU/1990/540"⟩, ⟨478, "DU/1999/360"⟩, ⟨481, "DU/1997/943"⟩, ⟨485, "DU/2024/1243"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨474, "DU/1972/341"⟩, ⟨476, "DU/1997/153"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1994_36
