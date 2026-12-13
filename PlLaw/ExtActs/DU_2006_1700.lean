import PlLaw.Ext

/-! DU/2006/1700: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_1700
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/351" => .obowiazujacy
  | "DU/1999/95" => .uchylony
  | "DU/2000/1321" => .obowiazujacy
  | "DU/2001/679" => .uchylony
  | "DU/2002/1229" => .uchylony
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2002/1671" => .uchylony
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2004/2087" => .uchylony
  | "DU/2004/881" => .obowiazujacy
  | "DU/2004/899" => .uchylony
  | "DU/2005/1631" => .uchylony
  | "DU/2005/2258" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1217" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨11, "DU/1991/351"⟩, ⟨13, "DU/2000/1321"⟩, ⟨14, "DU/2005/565"⟩, ⟨14, "DU/2005/2258"⟩, ⟨14, "DU/2002/1360"⟩, ⟨16, "DU/2003/789"⟩, ⟨17, "DU/2004/881"⟩, ⟨257, "DU/2005/565"⟩, ⟨257, "DU/2005/2258"⟩, ⟨257, "DU/2002/1360"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨11, "DU/2002/1229"⟩, ⟨12, "DU/2005/1631"⟩, ⟨12, "DU/1999/95"⟩, ⟨14, "DU/2004/2087"⟩, ⟨14, "DU/2006/1217"⟩, ⟨15, "DU/2002/1671"⟩, ⟨18, "DU/2004/899"⟩, ⟨254, "DU/2001/679"⟩, ⟨257, "DU/2004/2087"⟩, ⟨257, "DU/2006/1217"⟩, ⟨258, "DU/2004/1800"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_1700
