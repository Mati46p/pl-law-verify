import PlLaw.Ext

/-! DU/2016/1742: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1742
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/602" => .obowiazujacy
  | "DU/2011/1367" => .obowiazujacy
  | "DU/2011/1454" => .obowiazujacy
  | "DU/2012/1137" => .uchylony
  | "DU/2013/21" => .obowiazujacy
  | "DU/2015/1273" => .obowiazujacy
  | "DU/2015/1893" => .obowiazujacy
  | "DU/2016/1165" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/2011/1367"⟩, ⟨1, "DU/2011/1454"⟩, ⟨1, "DU/2015/1273"⟩, ⟨1, "DU/2015/1893"⟩, ⟨1, "DU/2016/542"⟩, ⟨1, "DU/2016/1165"⟩, ⟨14, "DU/2013/21"⟩, ⟨16, "DU/2013/21"⟩, ⟨20, "DU/1997/602"⟩, ⟨37, "DU/2013/21"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨20, "DU/2012/1137"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1742
