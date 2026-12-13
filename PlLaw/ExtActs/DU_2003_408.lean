import PlLaw.Ext

/-! DU/2003/408: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_408
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1934/502" => .uchylony
  | "DU/1946/321" => .uchylony
  | "DU/1950/312" => .uchylony
  | "DU/1964/93" => .obowiazujacy
  | "DU/1964/94" => .obowiazujacy
  | "DU/1974/142" => .obowiazujacy
  | "DU/1988/326" => .uchylony
  | "DU/1990/298" => .uchylony
  | "DU/1990/98" => .uchylony
  | "DU/1991/155" => .uchylony
  | "DU/1991/418" => .uchylony
  | "DU/1991/464" => .obowiazujacy
  | "DU/1991/480" => .uchylony
  | "DU/1991/91" => .obowiazujacy
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/478" => .obowiazujacy
  | "DU/1996/43" => .uchylony
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/754" => .uchylony
  | "DU/1997/769" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/702" => .obowiazujacy
  | "DU/2001/1117" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/209" => .uchylony
  | "DU/2001/508" => .obowiazujacy
  | "DU/2001/603" => .uchylony
  | "DU/2002/2" => .obowiazujacy
  | "DU/2002/369" => .uchylony
  | "DU/2002/984" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/93"⟩, ⟨44, "DU/1964/94"⟩, ⟨44, "DU/1974/142"⟩, ⟨44, "DU/1990/321"⟩, ⟨44, "DU/1994/388"⟩, ⟨47, "DU/1991/91"⟩, ⟨48, "DU/1991/464"⟩, ⟨49, "DU/2001/1189"⟩, ⟨49, "DU/2002/2"⟩, ⟨49, "DU/1997/769"⟩, ⟨52, "DU/2000/1037"⟩, ⟨52, "DU/2001/1117"⟩, ⟨59, "DU/1964/94"⟩, ⟨59, "DU/1994/591"⟩, ⟨59, "DU/1995/478"⟩, ⟨59, "DU/1997/554"⟩, ⟨59, "DU/1997/769"⟩, ⟨59, "DU/2000/702"⟩, ⟨59, "DU/2000/1037"⟩, ⟨59, "DU/2001/508"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨47, "DU/2002/369"⟩, ⟨48, "DU/2001/603"⟩, ⟨49, "DU/2001/209"⟩, ⟨49, "DU/2002/984"⟩, ⟨59, "DU/1934/502"⟩, ⟨59, "DU/1946/321"⟩, ⟨59, "DU/1950/312"⟩, ⟨59, "DU/1988/326"⟩, ⟨59, "DU/1990/98"⟩, ⟨59, "DU/1990/298"⟩, ⟨59, "DU/1991/155"⟩, ⟨59, "DU/1991/418"⟩, ⟨59, "DU/1991/480"⟩, ⟨59, "DU/1996/43"⟩, ⟨59, "DU/1997/754"⟩, ⟨59, "DU/1999/1178"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_408
