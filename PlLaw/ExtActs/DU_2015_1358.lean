import PlLaw.Ext

/-! DU/2015/1358: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1358
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2008/634" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/619" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2010/619" => .obowiazujacy
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2015/222" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨111, "DU/2009/1240"⟩, ⟨114, "DU/2009/1240"⟩, ⟨115, "DU/2015/222"⟩, ⟨151, "DU/1960/168"⟩, ⟨155, "DU/2002/1270"⟩, ⟨174, "DU/1964/93"⟩, ⟨190, "DU/2002/1270"⟩, ⟨206, "DU/2015/222"⟩, ⟨207, "DU/2009/1240"⟩, ⟨239, "DU/2010/618"⟩, ⟨239, "DU/2010/619"⟩, ⟨264, "DU/2011/1092"⟩, ⟨277, "DU/2011/1092"⟩, ⟨309, "DU/2015/222"⟩, ⟨319, "DU/2008/634"⟩, ⟨324, "DU/2009/619"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1358
