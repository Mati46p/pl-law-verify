import PlLaw.Ext

/-! DU/1998/1115: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1998_1115
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/385" => .uchylony
  | "DU/1991/408" => .uchylony
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/314" => .uchylony
  | "DU/1992/315" => .uchylony
  | "DU/1993/200" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/3" => .obowiazujacy
  | "DU/1994/509" => .uchylony
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/682" => .uchylony
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/34" => .uchylony
  | "DU/1996/410" => .uchylony
  | "DU/1997/1041" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/590" => .uchylony
  | "DU/1997/661" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/310" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/756" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1994/591"⟩, ⟨0, "DU/1996/110"⟩, ⟨0, "DU/1997/661"⟩, ⟨0, "DU/1997/769"⟩, ⟨0, "DU/1997/1041"⟩, ⟨0, "DU/1998/668"⟩, ⟨0, "DU/1998/756"⟩, ⟨32, "DU/1997/661"⟩, ⟨32, "DU/1997/1041"⟩, ⟨39, "DU/1997/152"⟩, ⟨39, "DU/1997/554"⟩, ⟨39, "DU/1998/668"⟩, ⟨63, "DU/1998/668"⟩, ⟨73, "DU/1992/254"⟩, ⟨73, "DU/1994/3"⟩, ⟨73, "DU/1994/163"⟩, ⟨73, "DU/1994/591"⟩, ⟨73, "DU/1996/110"⟩, ⟨73, "DU/1997/661"⟩, ⟨73, "DU/1997/770"⟩, ⟨73, "DU/1997/943"⟩, ⟨73, "DU/1998/668"⟩, ⟨80, "DU/1993/200"⟩, ⟨81, "DU/1998/668"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1991/408"⟩, ⟨0, "DU/1992/315"⟩, ⟨0, "DU/1995/682"⟩, ⟨63, "DU/1996/410"⟩, ⟨73, "DU/1990/385"⟩, ⟨73, "DU/1992/314"⟩, ⟨73, "DU/1994/509"⟩, ⟨73, "DU/1996/34"⟩, ⟨73, "DU/1997/153"⟩, ⟨73, "DU/1997/590"⟩, ⟨73, "DU/1998/310"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1998_1115
