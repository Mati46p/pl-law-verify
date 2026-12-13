import PlLaw.Ext

/-! DU/2007/1378: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_1378
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/59" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/157" => .uchylony
  | "DU/1984/268" => .obowiazujacy
  | "DU/1991/200" => .uchylony
  | "DU/1991/350" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/1071" => .uchylony
  | "DU/2000/176" => .uchylony
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2003/424" => .uchylony
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1203" => .obowiazujacy
  | "DU/2004/623" => .obowiazujacy
  | "DU/2005/1366" => .obowiazujacy
  | "DU/2005/1954" => .uchylony
  | "DU/2005/565" => .obowiazujacy
  | "DU/2005/60" => .uchylony
  | "DU/2005/732" => .uchylony
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2006/501" => .obowiazujacy
  | "DU/2006/969" => .uchylony
  | "DU/2006/992" => .uchylony
  | "DU/2007/427" => .obowiazujacy
  | "DU/2007/747" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨11, "DU/1966/151"⟩, ⟨78, "DU/1997/553"⟩, ⟨87, "DU/1964/59"⟩, ⟨96, "DU/1984/268"⟩, ⟨161, "DU/2005/565"⟩, ⟨161, "DU/2006/65"⟩, ⟨161, "DU/2006/501"⟩, ⟨163, "DU/2005/565"⟩, ⟨163, "DU/1960/168"⟩, ⟨219, "DU/1960/168"⟩, ⟨224, "DU/1966/151"⟩, ⟨233, "DU/2005/1366"⟩, ⟨243, "DU/1964/296"⟩, ⟨243, "DU/1966/151"⟩, ⟨244, "DU/1966/151"⟩, ⟨265, "DU/2006/1630"⟩, ⟨265, "DU/2007/427"⟩, ⟨265, "DU/2007/747"⟩, ⟨265, "DU/2003/2255"⟩, ⟨282, "DU/1964/59"⟩, ⟨285, "DU/1964/296"⟩, ⟨289, "DU/1966/151"⟩, ⟨290, "DU/1991/350"⟩, ⟨291, "DU/1997/553"⟩, ⟨292, "DU/1997/926"⟩, ⟨295, "DU/2004/623"⟩, ⟨295, "DU/2004/1203"⟩, ⟨295, "DU/2006/1119"⟩, ⟨298, "DU/2006/1630"⟩, ⟨298, "DU/2007/427"⟩, ⟨298, "DU/2007/747"⟩, ⟨298, "DU/2003/2255"⟩, ⟨319, "DU/2005/1366"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨11, "DU/2005/1954"⟩, ⟨96, "DU/2006/969"⟩, ⟨163, "DU/2000/1071"⟩, ⟨233, "DU/2005/732"⟩, ⟨234, "DU/1991/200"⟩, ⟨234, "DU/1974/157"⟩, ⟨241, "DU/2005/732"⟩, ⟨243, "DU/1974/157"⟩, ⟨247, "DU/2005/732"⟩, ⟨249, "DU/1974/157"⟩, ⟨265, "DU/2006/992"⟩, ⟨289, "DU/2005/1954"⟩, ⟨290, "DU/2000/176"⟩, ⟨292, "DU/2005/60"⟩, ⟨295, "DU/2003/424"⟩, ⟨298, "DU/2006/992"⟩, ⟨299, "DU/2004/1001"⟩, ⟨319, "DU/2005/732"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_1378
