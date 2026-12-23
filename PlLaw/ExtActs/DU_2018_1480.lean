import PlLaw.Ext

/-! DU/2018/1480: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1480
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1123" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨12, "DU/2018/646"⟩, ⟨12, "DU/2009/1240"⟩, ⟨18, "DU/2018/646"⟩, ⟨91, "DU/2009/1240"⟩, ⟨120, "DU/2001/1371"⟩, ⟨215, "DU/2018/646"⟩, ⟨409, "DU/2018/646"⟩, ⟨432, "DU/1997/926"⟩, ⟨477, "DU/1997/602"⟩, ⟨569, "DU/1960/168"⟩, ⟨570, "DU/1960/168"⟩, ⟨651, "DU/2001/1148"⟩, ⟨652, "DU/2019/1123"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1480
