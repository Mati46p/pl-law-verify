import PlLaw.Ext

/-! DU/2001/498: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_498
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/461" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/422" => .uchylony
  | "DU/1992/254" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1995/163" => .uchylony
  | "DU/1995/17" => .uchylony
  | "DU/1995/515" => .obowiazujacy
  | "DU/1996/461" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/31" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1990/462"⟩, ⟨0, "DU/1992/254"⟩, ⟨0, "DU/1993/52"⟩, ⟨0, "DU/1994/214"⟩, ⟨0, "DU/1995/515"⟩, ⟨0, "DU/1996/496"⟩, ⟨0, "DU/1996/583"⟩, ⟨0, "DU/1997/554"⟩, ⟨0, "DU/1997/770"⟩, ⟨0, "DU/1999/1255"⟩, ⟨207, "DU/1990/461"⟩, ⟨207, "DU/1997/31"⟩, ⟨207, "DU/1997/271"⟩, ⟨207, "DU/2000/136"⟩, ⟨207, "DU/2000/1268"⟩, ⟨212, "DU/1996/461"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1991/422"⟩, ⟨0, "DU/1995/17"⟩, ⟨0, "DU/1995/163"⟩, ⟨0, "DU/1997/153"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_498
