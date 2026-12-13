import PlLaw.Ext

/-! DU/2000/69: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_69
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1981/101" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1985/262" => .uchylony
  | "DU/1985/98" => .uchylony
  | "DU/1987/123" => .obowiazujacy
  | "DU/1988/132" => .obowiazujacy
  | "DU/1989/178" => .obowiazujacy
  | "DU/1989/24" => .uchylony
  | "DU/1990/121" => .obowiazujacy
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1991/443" => .obowiazujacy
  | "DU/1991/471" => .uchylony
  | "DU/1992/254" => .obowiazujacy
  | "DU/1993/1" => .uchylony
  | "DU/1995/163" => .uchylony
  | "DU/1995/640" => .obowiazujacy
  | "DU/1995/701" => .obowiazujacy
  | "DU/1996/350" => .obowiazujacy
  | "DU/1996/402" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/647" => .uchylony
  | "DU/1997/1080" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/469" => .uchylony
  | "DU/1997/604" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/1997/883" => .uchylony
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1014" => .uchylony
  | "DU/1998/1016" => .obowiazujacy
  | "DU/1998/1059" => .uchylony
  | "DU/1998/1065" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/756" => .obowiazujacy
  | "DU/1998/860" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/360" => .obowiazujacy
  | "DU/1999/483" => .uchylony
  | "DU/1999/485" => .uchylony
  | "DU/1999/684" => .uchylony
  | "DU/1999/778" => .obowiazujacy
  | "DU/1999/802" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨58, "DU/1981/101"⟩, ⟨58, "DU/1982/214"⟩, ⟨58, "DU/1987/123"⟩, ⟨58, "DU/1989/178"⟩, ⟨58, "DU/1991/443"⟩, ⟨58, "DU/1995/701"⟩, ⟨58, "DU/1996/350"⟩, ⟨58, "DU/1996/496"⟩, ⟨58, "DU/1998/1016"⟩, ⟨58, "DU/1998/1065"⟩, ⟨58, "DU/1999/1255"⟩, ⟨59, "DU/1982/214"⟩, ⟨59, "DU/1984/187"⟩, ⟨59, "DU/1988/132"⟩, ⟨59, "DU/1989/178"⟩, ⟨59, "DU/1990/121"⟩, ⟨59, "DU/1991/234"⟩, ⟨59, "DU/1991/400"⟩, ⟨59, "DU/1991/425"⟩, ⟨59, "DU/1992/254"⟩, ⟨59, "DU/1992/451"⟩, ⟨59, "DU/1994/704"⟩, ⟨59, "DU/1995/640"⟩, ⟨59, "DU/1996/496"⟩, ⟨59, "DU/1997/604"⟩, ⟨59, "DU/1997/943"⟩, ⟨59, "DU/1998/860"⟩, ⟨59, "DU/1998/1016"⟩, ⟨59, "DU/1998/1118"⟩, ⟨59, "DU/1999/778"⟩, ⟨66, "DU/1998/668"⟩, ⟨66, "DU/1987/123"⟩, ⟨69, "DU/1996/496"⟩, ⟨69, "DU/1998/756"⟩, ⟨70, "DU/1996/350"⟩, ⟨70, "DU/1996/638"⟩, ⟨70, "DU/1997/604"⟩, ⟨70, "DU/1997/679"⟩, ⟨70, "DU/1997/770"⟩, ⟨70, "DU/1997/1080"⟩, ⟨70, "DU/1998/1118"⟩, ⟨70, "DU/1999/527"⟩, ⟨71, "DU/1999/360"⟩, ⟨71, "DU/1999/778"⟩, ⟨71, "DU/1999/1255"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨58, "DU/1985/98"⟩, ⟨58, "DU/1985/262"⟩, ⟨58, "DU/1993/1"⟩, ⟨58, "DU/1995/163"⟩, ⟨58, "DU/1996/402"⟩, ⟨58, "DU/1996/647"⟩, ⟨58, "DU/1997/469"⟩, ⟨58, "DU/1997/883"⟩, ⟨59, "DU/1989/24"⟩, ⟨59, "DU/1996/402"⟩, ⟨59, "DU/1997/882"⟩, ⟨59, "DU/1999/483"⟩, ⟨66, "DU/1991/471"⟩, ⟨66, "DU/1999/483"⟩, ⟨69, "DU/1995/163"⟩, ⟨69, "DU/1996/647"⟩, ⟨69, "DU/1997/883"⟩, ⟨69, "DU/1998/1014"⟩, ⟨69, "DU/1998/1059"⟩, ⟨69, "DU/1999/684"⟩, ⟨69, "DU/1999/802"⟩, ⟨70, "DU/1997/153"⟩, ⟨71, "DU/1998/1014"⟩, ⟨71, "DU/1999/485"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_69
