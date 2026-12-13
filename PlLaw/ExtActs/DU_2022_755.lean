import PlLaw.Ext

/-! DU/2022/755: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_755
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1998/887" => .obowiazujacy
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2007/589" => .obowiazujacy
  | "DU/2008/1656" => .obowiazujacy
  | "DU/2018/1924" => .uchylony
  | "DU/2019/1205" => .uchylony
  | "DU/2019/1251" => .uchylony
  | "DU/2021/1529" => .obowiazujacy
  | "DU/2021/1621" => .obowiazujacy
  | "DU/2021/1834" => .obowiazujacy
  | "DU/2021/423" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2021/1621"⟩, ⟨0, "DU/2008/1656"⟩, ⟨9, "DU/1998/887"⟩, ⟨12, "DU/2021/1621"⟩, ⟨12, "DU/2021/1834"⟩, ⟨12, "DU/2002/1673"⟩, ⟨17, "DU/2021/1529"⟩, ⟨17, "DU/2007/589"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/1924"⟩, ⟨9, "DU/2021/423"⟩, ⟨12, "DU/2019/1205"⟩, ⟨17, "DU/2019/1251"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_755
