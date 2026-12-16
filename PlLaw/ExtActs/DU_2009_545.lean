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
def okRefs : List ExtRef := [⟨0, "DU/1997/484"⟩, ⟨34, "DU/2003/594"⟩, ⟨46, "DU/1992/86"⟩, ⟨52, "DU/1995/654"⟩, ⟨60, "DU/1996/32"⟩, ⟨61, "DU/1997/939"⟩, ⟨62, "DU/1999/690"⟩, ⟨63, "DU/2001/27"⟩, ⟨64, "DU/2002/1922"⟩, ⟨64, "DU/1995/654"⟩, ⟨69, "DU/2005/684"⟩, ⟨70, "DU/2006/1844"⟩, ⟨92, "DU/1992/86"⟩, ⟨93, "DU/1992/86"⟩, ⟨101, "DU/1992/86"⟩, ⟨101, "DU/1996/32"⟩, ⟨101, "DU/1999/690"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨49, "DU/1995/18"⟩, ⟨65, "DU/2004/177"⟩, ⟨68, "DU/2005/491"⟩, ⟨75, "DU/1995/18"⟩, ⟨77, "DU/1991/446"⟩, ⟨99, "DU/2004/1262"⟩, ⟨101, "DU/2004/177"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_545
