import PlLaw.Ext

/-! DU/2019/1907: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1907
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/163" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2014/1863" => .obowiazujacy
  | "DU/2018/2435" => .uchylony
  | "DU/2019/1352" => .uchylony
  | "DU/2019/1390" => .uchylony
  | "DU/2019/1622" => .obowiazujacy
  | "DU/2019/1649" => .obowiazujacy
  | "DU/2019/198" => .uchylony
  | "DU/2019/869" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨4, "DU/1994/163"⟩, ⟨5, "DU/2014/1863"⟩, ⟨11, "DU/2019/1622"⟩, ⟨11, "DU/2019/1649"⟩, ⟨11, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/2435"⟩, ⟨4, "DU/2019/1352"⟩, ⟨5, "DU/2019/1390"⟩, ⟨9, "DU/2019/198"⟩, ⟨11, "DU/2019/869"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1907
