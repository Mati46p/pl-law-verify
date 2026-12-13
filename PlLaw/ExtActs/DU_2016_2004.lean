import PlLaw.Ext

/-! DU/2016/2004: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_2004
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/425" => .obowiazujacy
  | "DU/1997/593" => .obowiazujacy
  | "DU/2010/1626" => .obowiazujacy
  | "DU/2014/1184" => .uchylony
  | "DU/2015/1183" => .obowiazujacy
  | "DU/2016/1943" => .uchylony
  | "DU/2016/1954" => .obowiazujacy
  | "DU/2016/1985" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨15, "DU/2016/1954"⟩, ⟨15, "DU/2016/1985"⟩, ⟨15, "DU/1991/425"⟩, ⟨31, "DU/1991/425"⟩, ⟨39, "DU/1991/425"⟩, ⟨75, "DU/1997/593"⟩, ⟨87, "DU/2010/1626"⟩, ⟨87, "DU/2015/1183"⟩, ⟨113, "DU/1991/425"⟩, ⟨120, "DU/1991/425"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨15, "DU/2016/1943"⟩, ⟨75, "DU/2014/1184"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_2004
