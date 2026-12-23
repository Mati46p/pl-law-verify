import PlLaw.Ext

/-! DU/2016/1923: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1923
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/31" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2006/61" => .obowiazujacy
  | "DU/2015/2115" => .uchylony
  | "DU/2016/1020" => .obowiazujacy
  | "DU/2016/1250" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/1727" => .uchylony
  | "DU/2016/1823" => .obowiazujacy
  | "DU/2016/1920" => .obowiazujacy
  | "DU/2016/543" => .uchylony
  | "DU/2016/615" => .obowiazujacy
  | "DU/2016/749" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/1823"⟩, ⟨0, "DU/2016/1920"⟩, ⟨0, "DU/2003/789"⟩, ⟨127, "DU/2016/749"⟩, ⟨127, "DU/2016/1020"⟩, ⟨127, "DU/2016/1250"⟩, ⟨127, "DU/2016/1579"⟩, ⟨127, "DU/1997/943"⟩, ⟨128, "DU/2016/615"⟩, ⟨128, "DU/2006/61"⟩, ⟨173, "DU/1991/31"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/1727"⟩, ⟨127, "DU/2016/543"⟩, ⟨128, "DU/2015/2115"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1923
