import PlLaw.Ext

/-! DU/2007/766: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_766
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1982/228" => .uchylony
  | "DU/1989/104" => .obowiazujacy
  | "DU/1990/398" => .uchylony
  | "DU/1994/535" => .obowiazujacy
  | "DU/1996/3" => .obowiazujacy
  | "DU/1996/703" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/556" => .obowiazujacy
  | "DU/1997/753" => .obowiazujacy
  | "DU/1998/602" => .uchylony
  | "DU/1999/930" => .obowiazujacy
  | "DU/2000/544" => .uchylony
  | "DU/2000/985" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/499" => .uchylony
  | "DU/2001/855" => .uchylony
  | "DU/2002/109" => .uchylony
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2002/927" => .uchylony
  | "DU/2002/984" => .uchylony
  | "DU/2003/1547" => .uchylony
  | "DU/2003/507" => .obowiazujacy
  | "DU/2003/874" => .obowiazujacy
  | "DU/2004/1055" => .obowiazujacy
  | "DU/2004/219" => .uchylony
  | "DU/2006/1472" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2007/162" => .obowiazujacy
  | "DU/2007/765" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/296"⟩, ⟨9, "DU/2003/874"⟩, ⟨9, "DU/2004/1055"⟩, ⟨9, "DU/1989/104"⟩, ⟨13, "DU/1994/535"⟩, ⟨14, "DU/2002/1271"⟩, ⟨14, "DU/2006/1472"⟩, ⟨14, "DU/1996/3"⟩, ⟨15, "DU/1996/703"⟩, ⟨16, "DU/1997/555"⟩, ⟨30, "DU/1997/556"⟩, ⟨31, "DU/1997/753"⟩, ⟨38, "DU/1999/930"⟩, ⟨41, "DU/2000/985"⟩, ⟨45, "DU/2001/1070"⟩, ⟨46, "DU/2003/507"⟩, ⟨46, "DU/2003/782"⟩, ⟨47, "DU/2006/1592"⟩, ⟨47, "DU/2007/162"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨4, "DU/2002/109"⟩, ⟨4, "DU/1982/228"⟩, ⟨9, "DU/2001/855"⟩, ⟨10, "DU/2000/544"⟩, ⟨10, "DU/1990/398"⟩, ⟨14, "DU/2002/927"⟩, ⟨14, "DU/2002/984"⟩, ⟨35, "DU/2003/1547"⟩, ⟨35, "DU/1998/602"⟩, ⟨38, "DU/2007/765"⟩, ⟨42, "DU/2001/499"⟩, ⟨47, "DU/2004/219"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_766
