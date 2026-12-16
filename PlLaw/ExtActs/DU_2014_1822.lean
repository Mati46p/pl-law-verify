import PlLaw.Ext

/-! DU/2014/1822: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_1822
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2014/1822" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/398" => .uchylony
  | "DU/2022/2057" => .uchylony
  | "DU/2023/1088" => .obowiazujacy
  | "DU/2023/1545" => .uchylony
  | "DU/2023/1560" => .obowiazujacy
  | "DU/2023/1605" => .uchylony
  | "DU/2023/1675" => .obowiazujacy
  | "DU/2023/1692" => .obowiazujacy
  | "DU/2023/1720" => .obowiazujacy
  | "DU/2023/1917" => .uchylony
  | "DU/2023/1972" => .obowiazujacy
  | "DU/2023/658" => .obowiazujacy
  | "DU/2023/775" => .uchylony
  | "DU/2023/803" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/658"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2014/1822"⟩, ⟨1, "DU/2023/658"⟩, ⟨11, "DU/2023/1088"⟩, ⟨11, "DU/2023/1560"⟩, ⟨11, "DU/1991/351"⟩, ⟨32, "DU/2023/803"⟩, ⟨32, "DU/1960/168"⟩, ⟨34, "DU/1960/168"⟩, ⟨151, "DU/1982/214"⟩, ⟨154, "DU/2023/1720"⟩, ⟨154, "DU/2019/2019"⟩, ⟨299, "DU/2023/1675"⟩, ⟨299, "DU/2023/1692"⟩, ⟨299, "DU/2023/1972"⟩, ⟨299, "DU/2009/417"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/398"⟩, ⟨11, "DU/2022/2057"⟩, ⟨32, "DU/2023/775"⟩, ⟨151, "DU/2023/1917"⟩, ⟨154, "DU/2023/1605"⟩, ⟨299, "DU/2023/1545"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_1822
