import PlLaw.Ext

/-! DU/2014/486: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_486
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/779" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2009/1323" => .uchylony
  | "DU/2011/1687" => .uchylony
  | "DU/2011/675" => .uchylony
  | "DU/2012/1137" => .uchylony
  | "DU/2013/1247" => .obowiazujacy
  | "DU/2013/1383" => .uchylony
  | "DU/2013/1404" => .uchylony
  | "DU/2013/1414" => .uchylony
  | "DU/2013/1446" => .obowiazujacy
  | "DU/2013/395" => .uchylony
  | "DU/2013/765" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/602"⟩, ⟨5, "DU/1990/179"⟩, ⟨8, "DU/1990/462"⟩, ⟨11, "DU/1997/779"⟩, ⟨12, "DU/2013/765"⟩, ⟨12, "DU/2013/1247"⟩, ⟨12, "DU/2001/1148"⟩, ⟨13, "DU/2001/1371"⟩, ⟨15, "DU/2013/1446"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2012/1137"⟩, ⟨5, "DU/2011/1687"⟩, ⟨8, "DU/2011/675"⟩, ⟨11, "DU/2013/1383"⟩, ⟨12, "DU/2013/395"⟩, ⟨13, "DU/2013/1414"⟩, ⟨14, "DU/2013/1404"⟩, ⟨14, "DU/2009/1323"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_486
