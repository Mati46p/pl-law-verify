import PlLaw.Ext

/-! DU/2016/2020: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_2020
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/152" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2005/1365" => .uchylony
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2009/1708" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2015/1991" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/152"⟩, ⟨53, "DU/1999/636"⟩, ⟨54, "DU/2006/1410"⟩, ⟨63, "DU/2009/1708"⟩, ⟨68, "DU/1997/152"⟩, ⟨72, "DU/2011/658"⟩, ⟨73, "DU/2011/657"⟩, ⟨74, "DU/2011/1039"⟩, ⟨75, "DU/2015/1991"⟩, ⟨110, "DU/1999/636"⟩, ⟨110, "DU/2011/658"⟩, ⟨110, "DU/2015/1991"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨40, "DU/2005/1365"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_2020
