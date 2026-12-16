import PlLaw.Ext

/-! DU/2015/1607: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1607
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/124" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/593" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2007/1170" => .obowiazujacy
  | "DU/2011/1133" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2003/1176"⟩, ⟨120, "DU/1990/462"⟩, ⟨121, "DU/1991/350"⟩, ⟨122, "DU/1991/425"⟩, ⟨123, "DU/2004/593"⟩, ⟨127, "DU/2006/1635"⟩, ⟨128, "DU/2007/1170"⟩, ⟨131, "DU/2011/814"⟩, ⟨132, "DU/2011/1133"⟩, ⟨136, "DU/2013/1650"⟩, ⟨240, "DU/1982/124"⟩, ⟨244, "DU/2003/1176"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨124, "DU/2004/1001"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1607
