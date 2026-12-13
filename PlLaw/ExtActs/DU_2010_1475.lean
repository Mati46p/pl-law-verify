import PlLaw.Ext

/-! DU/2010/1475: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_1475
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1984/268" => .obowiazujacy
  | "DU/1991/31" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/2002/1682" => .obowiazujacy
  | "DU/2006/969" => .uchylony
  | "DU/2009/1241" => .obowiazujacy
  | "DU/2010/1407" => .uchylony
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2010/1461" => .obowiazujacy
  | "DU/2010/307" => .uchylony
  | "DU/2010/613" => .uchylony
  | "DU/2010/620" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2010/1427"⟩, ⟨0, "DU/1997/776"⟩, ⟨44, "DU/1984/268"⟩, ⟨45, "DU/2010/620"⟩, ⟨45, "DU/2010/1461"⟩, ⟨45, "DU/1991/31"⟩, ⟨46, "DU/1991/350"⟩, ⟨47, "DU/2002/1682"⟩, ⟨48, "DU/2009/1241"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2010/1407"⟩, ⟨44, "DU/2006/969"⟩, ⟨45, "DU/2010/613"⟩, ⟨46, "DU/2010/307"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_1475
