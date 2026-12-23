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
  | "DU/1998/1117" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2021/2333" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2023/658" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨21, "DU/2022/655"⟩, ⟨22, "DU/1998/1118"⟩, ⟨33, "DU/2021/2333"⟩, ⟨34, "DU/2022/655"⟩, ⟨37, "DU/1998/1118"⟩, ⟨43, "DU/1998/887"⟩, ⟨48, "DU/2021/2333"⟩, ⟨50, "DU/1998/1118"⟩, ⟨53, "DU/1998/1118"⟩, ⟨60, "DU/2023/658"⟩, ⟨68, "DU/1960/168"⟩, ⟨169, "DU/2022/655"⟩, ⟨181, "DU/2022/655"⟩, ⟨184, "DU/2022/655"⟩, ⟨257, "DU/1998/1117"⟩, ⟨259, "DU/1998/1117"⟩, ⟨265, "DU/2021/2333"⟩, ⟨274, "DU/1998/1118"⟩, ⟨306, "DU/1964/296"⟩, ⟨310, "DU/2020/2320"⟩, ⟨357, "DU/1998/887"⟩, ⟨358, "DU/1994/214"⟩, ⟨393, "DU/2022/655"⟩, ⟨400, "DU/1998/887"⟩, ⟨401, "DU/1998/887"⟩, ⟨406, "DU/2012/1529"⟩, ⟨443, "DU/1998/887"⟩, ⟨464, "DU/1990/540"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨468, "DU/1972/341"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1994_36
