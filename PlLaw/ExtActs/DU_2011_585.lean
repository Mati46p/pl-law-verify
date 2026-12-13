import PlLaw.Ext

/-! DU/2011/585: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_585
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2005/908" => .uchylony
  | "DU/2009/1223" => .uchylony
  | "DU/2009/1241" => .obowiazujacy
  | "DU/2009/1316" => .obowiazujacy
  | "DU/2010/1652" => .obowiazujacy
  | "DU/2010/278" => .uchylony
  | "DU/2010/307" => .uchylony
  | "DU/2011/397" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2009/1241"⟩, ⟨0, "DU/2009/1316"⟩, ⟨0, "DU/1994/591"⟩, ⟨5, "DU/1991/350"⟩, ⟨13, "DU/1992/86"⟩, ⟨24, "DU/1997/602"⟩, ⟨25, "DU/2000/1037"⟩, ⟨28, "DU/2010/1652"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2009/1223"⟩, ⟨0, "DU/2010/278"⟩, ⟨5, "DU/2010/307"⟩, ⟨13, "DU/2011/397"⟩, ⟨24, "DU/2005/908"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_585
