import PlLaw.Ext

/-! DU/1999/932: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1999_932
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1967/220" => .uchylony
  | "DU/1992/86" => .obowiazujacy
  | "DU/1995/2" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1999/903" => .uchylony
  | "DU/2000/1250" => .obowiazujacy
  | "DU/2000/959" => .obowiazujacy
  | "DU/2002/1287" => .obowiazujacy
  | "DU/2003/844" => .obowiazujacy
  | "DU/2015/1322" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/2000/1250"⟩, ⟨19, "DU/2000/1250"⟩, ⟨23, "DU/2003/844"⟩, ⟨24, "DU/1964/93"⟩, ⟨30, "DU/2002/1287"⟩, ⟨38, "DU/2000/959"⟩, ⟨86, "DU/1997/926"⟩, ⟨103, "DU/1992/86"⟩, ⟨144, "DU/2015/1322"⟩, ⟨146, "DU/2019/2019"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨35, "DU/1967/220"⟩, ⟨39, "DU/1999/903"⟩, ⟨133, "DU/1995/2"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1999_932
