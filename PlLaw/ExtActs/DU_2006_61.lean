import PlLaw.Ext

/-! DU/2006/61: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_61
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/627" => .obowiazujacy
  | "DU/1996/493" => .uchylony
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/2002/1397" => .uchylony
  | "DU/2003/1689" => .uchylony
  | "DU/2003/789" => .obowiazujacy
  | "DU/2003/919" => .uchylony
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/2571" => .uchylony
  | "DU/2004/2703" => .obowiazujacy
  | "DU/2005/1297" => .obowiazujacy
  | "DU/2005/1440" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2005/2104" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/2003/789"⟩, ⟨10, "DU/2004/2703"⟩, ⟨10, "DU/2005/1297"⟩, ⟨10, "DU/2005/1440"⟩, ⟨10, "DU/1994/627"⟩, ⟨16, "DU/2004/1546"⟩, ⟨22, "DU/1996/561"⟩, ⟨25, "DU/1997/484"⟩, ⟨27, "DU/1997/484"⟩, ⟨33, "DU/2005/1539"⟩, ⟨33, "DU/1997/940"⟩, ⟨34, "DU/2004/1546"⟩, ⟨52, "DU/1994/627"⟩, ⟨60, "DU/2004/2703"⟩, ⟨60, "DU/2005/1297"⟩, ⟨60, "DU/2005/1440"⟩, ⟨60, "DU/1994/627"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨10, "DU/2004/2571"⟩, ⟨22, "DU/2002/1397"⟩, ⟨22, "DU/1996/493"⟩, ⟨25, "DU/2003/1689"⟩, ⟨33, "DU/2003/919"⟩, ⟨33, "DU/2005/2104"⟩, ⟨60, "DU/2004/2571"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_61
