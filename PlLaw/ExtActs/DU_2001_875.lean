import PlLaw.Ext

/-! DU/2001/875: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_875
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/80" => .obowiazujacy
  | "DU/1984/268" => .obowiazujacy
  | "DU/1985/91" => .obowiazujacy
  | "DU/1989/349" => .uchylony
  | "DU/1990/223" => .uchylony
  | "DU/1993/431" => .uchylony
  | "DU/1994/3" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1995/713" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/1996/3" => .obowiazujacy
  | "DU/1996/409" => .obowiazujacy
  | "DU/1997/1079" => .obowiazujacy
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/369" => .uchylony
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/884" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/951" => .uchylony
  | "DU/1998/1126" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1999/750" => .uchylony
  | "DU/2000/1157" => .uchylony
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/550" => .uchylony
  | "DU/2001/320" => .obowiazujacy
  | "DU/2001/761" => .obowiazujacy
  | "DU/2001/811" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1996/3"⟩, ⟨0, "DU/1997/770"⟩, ⟨0, "DU/1998/668"⟩, ⟨0, "DU/1998/1126"⟩, ⟨54, "DU/1994/627"⟩, ⟨54, "DU/1998/668"⟩, ⟨54, "DU/2000/136"⟩, ⟨54, "DU/1982/80"⟩, ⟨55, "DU/1994/3"⟩, ⟨55, "DU/1996/409"⟩, ⟨55, "DU/1997/272"⟩, ⟨55, "DU/1997/926"⟩, ⟨55, "DU/1998/681"⟩, ⟨55, "DU/1984/268"⟩, ⟨59, "DU/2000/1268"⟩, ⟨59, "DU/1985/91"⟩, ⟨60, "DU/2001/320"⟩, ⟨61, "DU/1995/78"⟩, ⟨61, "DU/1997/370"⟩, ⟨61, "DU/1997/505"⟩, ⟨61, "DU/1997/1079"⟩, ⟨61, "DU/1998/668"⟩, ⟨61, "DU/2000/136"⟩, ⟨61, "DU/2000/1268"⟩, ⟨64, "DU/1995/713"⟩, ⟨64, "DU/1997/72"⟩, ⟨64, "DU/1997/554"⟩, ⟨64, "DU/1997/715"⟩, ⟨64, "DU/1997/884"⟩, ⟨64, "DU/1998/668"⟩, ⟨64, "DU/1999/401"⟩, ⟨64, "DU/2000/1268"⟩, ⟨68, "DU/1998/1126"⟩, ⟨69, "DU/2001/761"⟩, ⟨69, "DU/2001/811"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨54, "DU/1989/349"⟩, ⟨55, "DU/1993/431"⟩, ⟨59, "DU/1999/750"⟩, ⟨60, "DU/1997/951"⟩, ⟨60, "DU/2000/550"⟩, ⟨60, "DU/1990/223"⟩, ⟨64, "DU/1997/369"⟩, ⟨69, "DU/2000/1157"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_875
