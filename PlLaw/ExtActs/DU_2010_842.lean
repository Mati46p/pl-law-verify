import PlLaw.Ext

/-! DU/2010/842: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_842
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/59" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/1493" => .obowiazujacy
  | "DU/2007/277" => .uchylony
  | "DU/2008/1027" => .uchylony
  | "DU/2009/1362" => .uchylony
  | "DU/2009/1589" => .obowiazujacy
  | "DU/2010/146" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2005/1493"⟩, ⟨0, "DU/2009/1589"⟩, ⟨0, "DU/2010/146"⟩, ⟨15, "DU/1964/59"⟩, ⟨16, "DU/1964/296"⟩, ⟨17, "DU/1990/179"⟩, ⟨18, "DU/1997/553"⟩, ⟨31, "DU/1997/555"⟩, ⟨34, "DU/1997/557"⟩, ⟨38, "DU/2004/593"⟩, ⟨45, "DU/2004/2135"⟩, ⟨47, "DU/2004/593"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨17, "DU/2007/277"⟩, ⟨38, "DU/2009/1362"⟩, ⟨45, "DU/2008/1027"⟩, ⟨47, "DU/2009/1362"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_842
