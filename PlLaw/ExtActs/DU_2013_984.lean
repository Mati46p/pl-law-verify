import PlLaw.Ext

/-! DU/2013/984: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2013_984
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/94" => .uchylony
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2000/1321" => .obowiazujacy
  | "DU/2001/25" => .obowiazujacy
  | "DU/2001/734" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2007/343" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2009/1219" => .uchylony
  | "DU/2010/1384" => .uchylony
  | "DU/2010/1623" => .uchylony
  | "DU/2010/284" => .uchylony
  | "DU/2012/1059" => .uchylony
  | "DU/2012/1190" => .uchylony
  | "DU/2013/743" => .uchylony
  | "DU/2013/907" => .uchylony
  | "DU/2013/963" => .uchylony
  | "DU/2013/966" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/348"⟩, ⟨101, "DU/1994/414"⟩, ⟨104, "DU/1997/943"⟩, ⟨107, "DU/2000/1099"⟩, ⟨131, "DU/2001/25"⟩, ⟨134, "DU/2000/1321"⟩, ⟨135, "DU/2001/734"⟩, ⟨139, "DU/2005/1538"⟩, ⟨140, "DU/2007/343"⟩, ⟨155, "DU/2008/1505"⟩, ⟨155, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2012/1059"⟩, ⟨101, "DU/2010/1623"⟩, ⟨104, "DU/2013/743"⟩, ⟨107, "DU/2010/284"⟩, ⟨131, "DU/2009/1219"⟩, ⟨134, "DU/2013/963"⟩, ⟨135, "DU/2013/966"⟩, ⟨136, "DU/2013/907"⟩, ⟨136, "DU/2004/177"⟩, ⟨139, "DU/2010/1384"⟩, ⟨140, "DU/2012/1190"⟩, ⟨155, "DU/1998/94"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2013_984
