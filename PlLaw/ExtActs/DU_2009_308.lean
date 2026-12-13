import PlLaw.Ext

/-! DU/2009/308: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_308
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1936/282" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1996/2" => .uchylony
  | "DU/1996/703" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/938" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2002/665" => .uchylony
  | "DU/2003/1151" => .uchylony
  | "DU/2003/1689" => .uchylony
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/1667" => .uchylony
  | "DU/2004/871" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1954" => .uchylony
  | "DU/2005/2" => .uchylony
  | "DU/2005/2104" => .uchylony
  | "DU/2005/719" => .obowiazujacy
  | "DU/2006/501" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/1997/939"⟩, ⟨4, "DU/2004/1546"⟩, ⟨5, "DU/2005/1538"⟩, ⟨7, "DU/1997/934"⟩, ⟨17, "DU/1964/93"⟩, ⟨17, "DU/1936/282"⟩, ⟨17, "DU/2006/501"⟩, ⟨17, "DU/1996/703"⟩, ⟨17, "DU/2004/871"⟩, ⟨17, "DU/2005/719"⟩, ⟨17, "DU/2005/1538"⟩, ⟨19, "DU/1997/938"⟩, ⟨22, "DU/1997/939"⟩, ⟨23, "DU/1997/939"⟩, ⟨31, "DU/1997/484"⟩, ⟨90, "DU/1966/151"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2, "DU/2002/665"⟩, ⟨3, "DU/1996/2"⟩, ⟨6, "DU/2003/1151"⟩, ⟨7, "DU/2004/1667"⟩, ⟨19, "DU/2005/2"⟩, ⟨31, "DU/2003/1689"⟩, ⟨48, "DU/2005/2104"⟩, ⟨50, "DU/2005/2104"⟩, ⟨90, "DU/2005/1954"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_308
