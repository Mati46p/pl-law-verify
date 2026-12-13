import PlLaw.Ext

/-! DU/2009/417: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_417
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1985/170" => .uchylony
  | "DU/1994/535" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2004/353" => .uchylony
  | "DU/2007/74" => .uchylony
  | "DU/2008/857" => .uchylony
  | "DU/2008/993" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨19, "DU/1964/93"⟩, ⟨20, "DU/1964/93"⟩, ⟨47, "DU/1997/152"⟩, ⟨50, "DU/1997/152"⟩, ⟨78, "DU/1997/152"⟩, ⟨126, "DU/1998/887"⟩, ⟨126, "DU/1998/1118"⟩, ⟨129, "DU/1998/1118"⟩, ⟨144, "DU/1997/152"⟩, ⟨151, "DU/1960/168"⟩, ⟨193, "DU/2001/1198"⟩, ⟨216, "DU/1964/93"⟩, ⟨272, "DU/1960/168"⟩, ⟨275, "DU/1960/168"⟩, ⟨279, "DU/1994/535"⟩, ⟨310, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨14, "DU/2008/993"⟩, ⟨14, "DU/1985/170"⟩, ⟨47, "DU/2008/857"⟩, ⟨126, "DU/2007/74"⟩, ⟨126, "DU/2004/353"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_417
