import PlLaw.Ext

/-! DU/2016/906: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_906
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2003/496" => .uchylony
  | "DU/2004/1598" => .obowiazujacy
  | "DU/2005/1365" => .uchylony
  | "DU/2010/615" => .uchylony
  | "DU/2012/572" => .uchylony
  | "DU/2014/1620" => .uchylony
  | "DU/2015/1268" => .obowiazujacy
  | "DU/2015/249" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨30, "DU/2015/249"⟩, ⟨30, "DU/2015/1268"⟩, ⟨37, "DU/2004/1598"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3, "DU/2012/572"⟩, ⟨3, "DU/2005/1365"⟩, ⟨9, "DU/2005/1365"⟩, ⟨10, "DU/2005/1365"⟩, ⟨24, "DU/2005/1365"⟩, ⟨25, "DU/2005/1365"⟩, ⟨30, "DU/2014/1620"⟩, ⟨30, "DU/2010/615"⟩, ⟨36, "DU/2005/1365"⟩, ⟨37, "DU/2003/496"⟩, ⟨37, "DU/2005/1365"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_906
