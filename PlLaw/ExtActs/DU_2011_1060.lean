import PlLaw.Ext

/-! DU/2011/1060: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_1060
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2004/631" => .uchylony
  | "DU/2005/1462" => .obowiazujacy
  | "DU/2007/621" => .uchylony
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2011/1060" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/634" => .uchylony
  | "DU/2021/1344" => .uchylony
  | "DU/2021/1491" => .obowiazujacy
  | "DU/2021/2052" => .obowiazujacy
  | "DU/2021/735" => .uchylony
  | "DU/2022/1260" => .obowiazujacy
  | "DU/2022/1301" => .obowiazujacy
  | "DU/2022/1855" => .obowiazujacy
  | "DU/2022/459" => .uchylony
  | "DU/2022/830" => .obowiazujacy
  | "DU/2022/974" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2022/1260"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2011/1060"⟩, ⟨1, "DU/2022/1260"⟩, ⟨23, "DU/2022/830"⟩, ⟨23, "DU/1995/439"⟩, ⟨53, "DU/2021/1491"⟩, ⟨53, "DU/2021/2052"⟩, ⟨53, "DU/2022/1301"⟩, ⟨53, "DU/2022/1855"⟩, ⟨53, "DU/1960/168"⟩, ⟨66, "DU/2022/974"⟩, ⟨66, "DU/2002/1360"⟩, ⟨76, "DU/1960/168"⟩, ⟨105, "DU/2005/1462"⟩, ⟨105, "DU/2008/1227"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/634"⟩, ⟨23, "DU/2022/459"⟩, ⟨53, "DU/2021/735"⟩, ⟨66, "DU/2021/1344"⟩, ⟨105, "DU/2004/631"⟩, ⟨105, "DU/2007/621"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_1060
