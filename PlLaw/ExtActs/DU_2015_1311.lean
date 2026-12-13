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
  | "DU/1985/138" => .uchylony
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
  | "DU/2011/1599" => .uchylony
  | "DU/2011/925" => .uchylony
  | "DU/2012/270" => .uchylony
  | "DU/2012/855" => .obowiazujacy
  | "DU/2013/1150" => .uchylony
  | "DU/2013/1450" => .uchylony
  | "DU/2014/101" => .uchylony
  | "DU/2014/121" => .uchylony
  | "DU/2014/134" => .uchylony
  | "DU/2014/1619" => .uchylony
  | "DU/2014/164" => .uchylony
  | "DU/2014/183" => .obowiazujacy
  | "DU/2015/1045" => .obowiazujacy
  | "DU/2015/1224" => .obowiazujacy
  | "DU/2015/1240" => .obowiazujacy
  | "DU/2015/1259" => .obowiazujacy
  | "DU/2015/128" => .uchylony
  | "DU/2015/1302" => .obowiazujacy
  | "DU/2015/133" => .uchylony
  | "DU/2015/218" => .obowiazujacy
  | "DU/2015/507" => .uchylony
  | "DU/2015/613" => .uchylony
  | "DU/2015/615" => .uchylony
  | "DU/2015/748" => .uchylony
  | "DU/2015/790" => .uchylony
  | "DU/2015/978" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/93"⟩, ⟨14, "DU/1964/296"⟩, ⟨200, "DU/1966/151"⟩, ⟨235, "DU/1982/124"⟩, ⟨238, "DU/1982/145"⟩, ⟨244, "DU/1991/91"⟩, ⟨251, "DU/2015/1045"⟩, ⟨251, "DU/2015/1224"⟩, ⟨257, "DU/1997/926"⟩, ⟨260, "DU/1997/939"⟩, ⟨265, "DU/2015/1240"⟩, ⟨265, "DU/2015/1302"⟩, ⟨265, "DU/1998/1118"⟩, ⟨266, "DU/2001/509"⟩, ⟨269, "DU/2001/1070"⟩, ⟨270, "DU/2002/1069"⟩, ⟨273, "DU/2002/1270"⟩, ⟨277, "DU/2015/978"⟩, ⟨277, "DU/2015/1259"⟩, ⟨277, "DU/2012/855"⟩, ⟨278, "DU/2014/183"⟩, ⟨279, "DU/2015/218"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2014/121"⟩, ⟨14, "DU/2014/101"⟩, ⟨200, "DU/2014/1619"⟩, ⟨235, "DU/2015/615"⟩, ⟨238, "DU/2015/507"⟩, ⟨243, "DU/2011/1599"⟩, ⟨243, "DU/1985/138"⟩, ⟨244, "DU/2014/164"⟩, ⟨251, "DU/2015/790"⟩, ⟨251, "DU/1997/882"⟩, ⟨257, "DU/2015/613"⟩, ⟨260, "DU/2015/128"⟩, ⟨265, "DU/2015/748"⟩, ⟨266, "DU/2011/925"⟩, ⟨269, "DU/2015/133"⟩, ⟨270, "DU/2014/134"⟩, ⟨273, "DU/2012/270"⟩, ⟨276, "DU/2013/1150"⟩, ⟨276, "DU/2005/1417"⟩, ⟨277, "DU/2013/1450"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1311
