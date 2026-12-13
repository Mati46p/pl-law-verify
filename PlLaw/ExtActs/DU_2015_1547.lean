import PlLaw.Ext

/-! DU/2015/1547: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1547
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1959/212" => .obowiazujacy
  | "DU/1990/461" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2013/1166" => .uchylony
  | "DU/2013/1635" => .obowiazujacy
  | "DU/2013/757" => .uchylony
  | "DU/2014/1877" => .obowiazujacy
  | "DU/2015/1336" => .obowiazujacy
  | "DU/2015/1485" => .obowiazujacy
  | "DU/2015/930" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/1959/212"⟩, ⟨7, "DU/1959/214"⟩, ⟨21, "DU/2002/1112"⟩, ⟨44, "DU/2006/1410"⟩, ⟨46, "DU/2006/1410"⟩, ⟨48, "DU/2015/1336"⟩, ⟨48, "DU/1990/461"⟩, ⟨90, "DU/2015/1485"⟩, ⟨90, "DU/2007/590"⟩, ⟨91, "DU/2013/1635"⟩, ⟨91, "DU/2014/1877"⟩, ⟨91, "DU/2014/1915"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨44, "DU/2013/757"⟩, ⟨48, "DU/2015/930"⟩, ⟨90, "DU/2013/1166"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1547
