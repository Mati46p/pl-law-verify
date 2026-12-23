import PlLaw.Ext

/-! DU/2022/1733: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1733
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/152" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/451" => .obowiazujacy
  | "DU/2015/1994" => .obowiazujacy
  | "DU/2020/836" => .uchylony
  | "DU/2021/1977" => .uchylony
  | "DU/2021/2120" => .obowiazujacy
  | "DU/2022/1095" => .obowiazujacy
  | "DU/2022/1344" => .obowiazujacy
  | "DU/2022/168" => .uchylony
  | "DU/2022/1720" => .uchylony
  | "DU/2022/1731" => .uchylony
  | "DU/2022/551" => .uchylony
  | "DU/2022/583" => .obowiazujacy
  | "DU/2022/830" => .obowiazujacy
  | "DU/2022/974" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2022/583"⟩, ⟨0, "DU/2022/830"⟩, ⟨0, "DU/2011/1039"⟩, ⟨17, "DU/1997/152"⟩, ⟨20, "DU/2021/2120"⟩, ⟨20, "DU/2022/830"⟩, ⟨20, "DU/2022/974"⟩, ⟨20, "DU/2022/1095"⟩, ⟨20, "DU/2022/1344"⟩, ⟨20, "DU/2001/1381"⟩, ⟨39, "DU/2006/1410"⟩, ⟨43, "DU/2022/974"⟩, ⟨43, "DU/2011/451"⟩, ⟨48, "DU/2015/1994"⟩, ⟨58, "DU/2022/583"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/551"⟩, ⟨17, "DU/2022/1731"⟩, ⟨20, "DU/2021/1977"⟩, ⟨39, "DU/2022/1720"⟩, ⟨43, "DU/2020/836"⟩, ⟨48, "DU/2022/168"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1733
