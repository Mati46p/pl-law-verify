import PlLaw.Ext

/-! DU/2005/1479: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_1479
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/5" => .uchylony
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/739" => .uchylony
  | "DU/1999/930" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2002/1397" => .uchylony
  | "DU/2002/1661" => .obowiazujacy
  | "DU/2002/557" => .uchylony
  | "DU/2004/27" => .uchylony
  | "DU/2004/2703" => .obowiazujacy
  | "DU/2005/111" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1999/930"⟩, ⟨214, "DU/2004/2703"⟩, ⟨214, "DU/2005/111"⟩, ⟨217, "DU/1996/561"⟩, ⟨218, "DU/1997/553"⟩, ⟨219, "DU/1997/555"⟩, ⟨225, "DU/1997/557"⟩, ⟨228, "DU/2001/1070"⟩, ⟨229, "DU/2002/1661"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨213, "DU/1991/5"⟩, ⟨213, "DU/1997/739"⟩, ⟨213, "DU/2002/557"⟩, ⟨214, "DU/2004/27"⟩, ⟨217, "DU/2002/1397"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_1479
