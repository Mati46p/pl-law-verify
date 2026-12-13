import PlLaw.Ext

/-! DU/2021/904: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_904
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2004/76" => .obowiazujacy
  | "DU/2007/427" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2015/308" => .uchylony
  | "DU/2015/349" => .obowiazujacy
  | "DU/2020/1341" => .uchylony
  | "DU/2020/1371" => .uchylony
  | "DU/2020/1845" => .uchylony
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2021/182" => .uchylony
  | "DU/2021/699" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2020/2320"⟩, ⟨9, "DU/2004/76"⟩, ⟨10, "DU/2007/427"⟩, ⟨11, "DU/2015/349"⟩, ⟨35, "DU/2008/1570"⟩, ⟨36, "DU/2008/1570"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/1341"⟩, ⟨0, "DU/2015/308"⟩, ⟨9, "DU/2021/699"⟩, ⟨10, "DU/2020/1371"⟩, ⟨11, "DU/2021/182"⟩, ⟨35, "DU/2020/1845"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_904
