import PlLaw.Ext

/-! DU/2004/577: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_577
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
  | "DU/1991/91" => .obowiazujacy
  | "DU/1994/592" => .uchylony
  | "DU/1996/475" => .obowiazujacy
  | "DU/2001/359" => .uchylony
  | "DU/2002/1058" => .uchylony
  | "DU/2002/1059" => .uchylony
  | "DU/2002/2052" => .uchylony
  | "DU/2002/369" => .uchylony
  | "DU/2002/86" => .uchylony
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2003/1505" => .uchylony
  | "DU/2003/2142" => .obowiazujacy
  | "DU/2003/408" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨40, "DU/1982/124"⟩, ⟨41, "DU/1982/145"⟩, ⟨42, "DU/2003/408"⟩, ⟨42, "DU/2003/1152"⟩, ⟨42, "DU/2003/2142"⟩, ⟨42, "DU/1991/91"⟩, ⟨43, "DU/2003/1152"⟩, ⟨44, "DU/1996/475"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2003/1505"⟩, ⟨40, "DU/2002/1058"⟩, ⟨41, "DU/2002/1059"⟩, ⟨42, "DU/2002/369"⟩, ⟨43, "DU/2001/359"⟩, ⟨43, "DU/2002/2052"⟩, ⟨43, "DU/1994/592"⟩, ⟨44, "DU/2002/86"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_577
