import PlLaw.Ext

/-! DU/2001/760: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_760
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/385" => .uchylony
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/314" => .uchylony
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/3" => .obowiazujacy
  | "DU/1994/509" => .uchylony
  | "DU/1994/591" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/34" => .uchylony
  | "DU/1997/153" => .uchylony
  | "DU/1997/590" => .uchylony
  | "DU/1997/661" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1115" => .obowiazujacy
  | "DU/1998/310" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/1314" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨17, "DU/1992/254"⟩, ⟨17, "DU/1994/3"⟩, ⟨17, "DU/1994/163"⟩, ⟨17, "DU/1994/591"⟩, ⟨17, "DU/1996/110"⟩, ⟨17, "DU/1997/661"⟩, ⟨17, "DU/1997/770"⟩, ⟨17, "DU/1997/943"⟩, ⟨17, "DU/1998/668"⟩, ⟨17, "DU/1998/1115"⟩, ⟨17, "DU/2000/1268"⟩, ⟨17, "DU/2000/1314"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨17, "DU/1990/385"⟩, ⟨17, "DU/1992/314"⟩, ⟨17, "DU/1994/509"⟩, ⟨17, "DU/1996/34"⟩, ⟨17, "DU/1997/153"⟩, ⟨17, "DU/1997/590"⟩, ⟨17, "DU/1998/310"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_760
