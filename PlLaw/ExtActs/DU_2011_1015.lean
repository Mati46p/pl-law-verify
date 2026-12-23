import PlLaw.Ext

/-! DU/2011/1015: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_1015
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/461" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1997/740" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2005/1221" => .uchylony
  | "DU/2006/1829" => .obowiazujacy
  | "DU/2006/696" => .uchylony
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/100" => .obowiazujacy
  | "DU/2009/67" => .uchylony
  | "DU/2010/1108" => .obowiazujacy
  | "DU/2010/1726" => .obowiazujacy
  | "DU/2011/255" => .obowiazujacy
  | "DU/2011/675" => .uchylony
  | "DU/2011/677" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2002/1112"⟩, ⟨341, "DU/2011/677"⟩, ⟨341, "DU/1990/462"⟩, ⟨344, "DU/1997/740"⟩, ⟨348, "DU/2006/1829"⟩, ⟨348, "DU/2009/100"⟩, ⟨348, "DU/2010/1726"⟩, ⟨349, "DU/2008/1227"⟩, ⟨379, "DU/2010/1108"⟩, ⟨379, "DU/2011/255"⟩, ⟨379, "DU/1990/461"⟩, ⟨381, "DU/1997/740"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2006/696"⟩, ⟨341, "DU/2011/675"⟩, ⟨344, "DU/2005/1221"⟩, ⟨379, "DU/2009/67"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_1015
