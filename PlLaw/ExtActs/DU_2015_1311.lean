import PlLaw.Ext

/-! DU/2015/1311: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1311
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
  | "DU/1991/91" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/509" => .obowiazujacy
  | "DU/2002/1069" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2005/1417" => .uchylony
  | "DU/2012/855" => .obowiazujacy
  | "DU/2014/183" => .obowiazujacy
  | "DU/2015/218" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/93"⟩, ⟨14, "DU/1964/296"⟩, ⟨97, "DU/1991/91"⟩, ⟨99, "DU/1966/151"⟩, ⟨175, "DU/1997/926"⟩, ⟨200, "DU/1966/151"⟩, ⟨235, "DU/1982/124"⟩, ⟨238, "DU/1982/145"⟩, ⟨244, "DU/1991/91"⟩, ⟨258, "DU/1997/926"⟩, ⟨261, "DU/1997/939"⟩, ⟨266, "DU/1998/1118"⟩, ⟨267, "DU/2001/509"⟩, ⟨270, "DU/2001/1070"⟩, ⟨271, "DU/2002/1069"⟩, ⟨274, "DU/2002/1270"⟩, ⟨278, "DU/2012/855"⟩, ⟨279, "DU/2014/183"⟩, ⟨280, "DU/2015/218"⟩, ⟨303, "DU/1966/151"⟩, ⟨303, "DU/1991/91"⟩, ⟨303, "DU/1998/1118"⟩, ⟨303, "DU/2002/1069"⟩, ⟨303, "DU/2015/218"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨251, "DU/1997/882"⟩, ⟨277, "DU/2005/1417"⟩, ⟨303, "DU/2005/1417"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1311
