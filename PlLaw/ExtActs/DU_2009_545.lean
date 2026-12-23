import PlLaw.Ext

/-! DU/2009/545: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_545
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/446" => .uchylony
  | "DU/1992/86" => .obowiazujacy
  | "DU/1995/18" => .uchylony
  | "DU/1995/654" => .obowiazujacy
  | "DU/1996/32" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1999/690" => .obowiazujacy
  | "DU/2001/27" => .obowiazujacy
  | "DU/2002/1922" => .obowiazujacy
  | "DU/2003/594" => .obowiazujacy
  | "DU/2004/1262" => .uchylony
  | "DU/2004/177" => .uchylony
  | "DU/2005/491" => .uchylony
  | "DU/2005/684" => .obowiazujacy
  | "DU/2006/1844" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/484"⟩, ⟨33, "DU/2003/594"⟩, ⟨44, "DU/1992/86"⟩, ⟨50, "DU/1995/654"⟩, ⟨58, "DU/1996/32"⟩, ⟨59, "DU/1997/939"⟩, ⟨60, "DU/1999/690"⟩, ⟨61, "DU/2001/27"⟩, ⟨62, "DU/2002/1922"⟩, ⟨67, "DU/2005/684"⟩, ⟨68, "DU/2006/1844"⟩, ⟨90, "DU/1992/86"⟩, ⟨91, "DU/1992/86"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨47, "DU/1995/18"⟩, ⟨63, "DU/2004/177"⟩, ⟨66, "DU/2005/491"⟩, ⟨73, "DU/1995/18"⟩, ⟨75, "DU/1991/446"⟩, ⟨97, "DU/2004/1262"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_545
