import PlLaw.Ext

/-! DU/2009/341: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_341
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/654" => .uchylony
  | "DU/2002/665" => .uchylony
  | "DU/2002/694" => .uchylony
  | "DU/2003/1151" => .uchylony
  | "DU/2003/1153" => .obowiazujacy
  | "DU/2003/1154" => .uchylony
  | "DU/2003/1505" => .uchylony
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/871" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/719" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2007/1186" => .uchylony
  | "DU/2008/888" => .obowiazujacy
  | "DU/2009/97" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨92, "DU/1964/93"⟩, ⟨93, "DU/1992/86"⟩, ⟨96, "DU/1994/591"⟩, ⟨131, "DU/2008/888"⟩, ⟨131, "DU/2009/97"⟩, ⟨131, "DU/1997/769"⟩, ⟨144, "DU/1997/939"⟩, ⟨149, "DU/2000/1037"⟩, ⟨154, "DU/2003/535"⟩, ⟨170, "DU/2003/1153"⟩, ⟨181, "DU/2004/871"⟩, ⟨181, "DU/2005/719"⟩, ⟨181, "DU/2005/1538"⟩, ⟨182, "DU/2004/1546"⟩, ⟨183, "DU/2005/719"⟩, ⟨183, "DU/2006/1119"⟩, ⟨191, "DU/2005/1538"⟩, ⟨192, "DU/2006/1119"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2003/1151"⟩, ⟨93, "DU/2000/654"⟩, ⟨96, "DU/2002/694"⟩, ⟨131, "DU/2007/1186"⟩, ⟨144, "DU/2002/665"⟩, ⟨150, "DU/2003/1505"⟩, ⟨178, "DU/2003/1154"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_341
