import PlLaw.Ext

/-! DU/2000/702: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_702
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1934/502" => .uchylony
  | "DU/1946/321" => .uchylony
  | "DU/1950/312" => .uchylony
  | "DU/1964/94" => .obowiazujacy
  | "DU/1988/326" => .uchylony
  | "DU/1990/298" => .uchylony
  | "DU/1990/98" => .uchylony
  | "DU/1991/155" => .uchylony
  | "DU/1991/418" => .uchylony
  | "DU/1991/480" => .uchylony
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/420" => .uchylony
  | "DU/1995/478" => .obowiazujacy
  | "DU/1996/43" => .uchylony
  | "DU/1996/703" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/754" => .uchylony
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/1997/945" => .uchylony
  | "DU/1998/1015" => .uchylony
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/610" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/669" => .obowiazujacy
  | "DU/1998/715" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/1999/1256" => .obowiazujacy
  | "DU/2000/270" => .uchylony
  | "DU/2000/554" => .obowiazujacy
  | "DU/2000/70" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1995/574"⟩, ⟨0, "DU/1997/554"⟩, ⟨0, "DU/1998/668"⟩, ⟨50, "DU/1964/94"⟩, ⟨50, "DU/1994/591"⟩, ⟨50, "DU/1995/478"⟩, ⟨50, "DU/1997/554"⟩, ⟨50, "DU/1997/769"⟩, ⟨55, "DU/1996/703"⟩, ⟨55, "DU/1997/769"⟩, ⟨55, "DU/1998/668"⟩, ⟨55, "DU/2000/554"⟩, ⟨59, "DU/1997/769"⟩, ⟨60, "DU/1998/669"⟩, ⟨60, "DU/1998/715"⟩, ⟨70, "DU/1997/934"⟩, ⟨70, "DU/1998/610"⟩, ⟨70, "DU/1998/668"⟩, ⟨70, "DU/1998/1118"⟩, ⟨70, "DU/1999/1256"⟩, ⟨75, "DU/1997/940"⟩, ⟨75, "DU/1998/669"⟩, ⟨75, "DU/2000/70"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1995/420"⟩, ⟨0, "DU/1997/754"⟩, ⟨50, "DU/1934/502"⟩, ⟨50, "DU/1946/321"⟩, ⟨50, "DU/1950/312"⟩, ⟨50, "DU/1988/326"⟩, ⟨50, "DU/1990/98"⟩, ⟨50, "DU/1990/298"⟩, ⟨50, "DU/1991/155"⟩, ⟨50, "DU/1991/418"⟩, ⟨50, "DU/1991/480"⟩, ⟨50, "DU/1996/43"⟩, ⟨50, "DU/1997/754"⟩, ⟨50, "DU/1999/1178"⟩, ⟨59, "DU/1998/1015"⟩, ⟨59, "DU/1999/1178"⟩, ⟨60, "DU/1997/754"⟩, ⟨60, "DU/1997/945"⟩, ⟨60, "DU/2000/270"⟩, ⟨78, "DU/1995/420"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_702
