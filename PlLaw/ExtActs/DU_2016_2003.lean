import PlLaw.Ext

/-! DU/2016/2003: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_2003
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1985/49" => .obowiazujacy
  | "DU/1995/433" => .obowiazujacy
  | "DU/1996/356" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/811" => .obowiazujacy
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2010/489" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | "DU/2015/1322" => .obowiazujacy
  | "DU/2015/1916" => .obowiazujacy
  | "DU/2015/1926" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1985/49"⟩, ⟨7, "DU/1995/433"⟩, ⟨10, "DU/1996/356"⟩, ⟨13, "DU/1997/943"⟩, ⟨14, "DU/2001/18"⟩, ⟨17, "DU/2001/811"⟩, ⟨18, "DU/2001/1381"⟩, ⟨21, "DU/2003/1176"⟩, ⟨31, "DU/2005/1485"⟩, ⟨32, "DU/2008/1227"⟩, ⟨33, "DU/2008/1570"⟩, ⟨34, "DU/2010/489"⟩, ⟨46, "DU/2010/675"⟩, ⟨56, "DU/2015/1322"⟩, ⟨59, "DU/2015/1916"⟩, ⟨60, "DU/2015/1926"⟩, ⟨75, "DU/1974/141"⟩, ⟨76, "DU/2008/1505"⟩, ⟨80, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨24, "DU/2004/1800"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_2003
