import PlLaw.Ext

/-! DU/2026/846: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2026_846
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
  | "DU/1987/123" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1996/475" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2001/509" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2017/648" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/926"⟩, ⟨143, "DU/1987/123"⟩, ⟨146, "DU/2016/1947"⟩, ⟨146, "DU/1999/930"⟩, ⟨163, "DU/1982/124"⟩, ⟨164, "DU/1982/145"⟩, ⟨165, "DU/1991/350"⟩, ⟨172, "DU/1992/86"⟩, ⟨178, "DU/1996/475"⟩, ⟨179, "DU/1997/939"⟩, ⟨179, "DU/1997/926"⟩, ⟨180, "DU/1999/930"⟩, ⟨198, "DU/2001/509"⟩, ⟨199, "DU/2002/1270"⟩, ⟨202, "DU/2004/535"⟩, ⟨203, "DU/2004/1546"⟩, ⟨203, "DU/1997/926"⟩, ⟨204, "DU/2005/1538"⟩, ⟨205, "DU/2006/1635"⟩, ⟨210, "DU/2009/11"⟩, ⟨215, "DU/2012/855"⟩, ⟨216, "DU/2015/1844"⟩, ⟨216, "DU/1997/926"⟩, ⟨217, "DU/2016/1947"⟩, ⟨225, "DU/2017/648"⟩, ⟨267, "DU/1982/124"⟩, ⟨267, "DU/1996/475"⟩, ⟨267, "DU/2002/1270"⟩, ⟨267, "DU/2005/1538"⟩, ⟨267, "DU/2015/1844"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2026_846
