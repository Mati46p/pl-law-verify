import PlLaw.Ext

/-! DU/2014/1199: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_1199
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1997/738" => .obowiazujacy
  | "DU/1998/94" => .uchylony
  | "DU/2007/232" => .uchylony
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2011/1371" => .obowiazujacy
  | "DU/2011/1687" => .uchylony
  | "DU/2013/1165" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2013/269" => .uchylony
  | "DU/2013/628" => .obowiazujacy
  | "DU/2014/1111" => .uchylony
  | "DU/2014/24" => .obowiazujacy
  | "DU/2014/616" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1990/179"⟩, ⟨58, "DU/1982/214"⟩, ⟨59, "DU/1997/738"⟩, ⟨60, "DU/2008/1505"⟩, ⟨61, "DU/2011/1371"⟩, ⟨61, "DU/2013/1650"⟩, ⟨64, "DU/2013/628"⟩, ⟨64, "DU/2013/1165"⟩, ⟨64, "DU/2014/24"⟩, ⟨65, "DU/2014/616"⟩, ⟨72, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2011/1687"⟩, ⟨58, "DU/2013/269"⟩, ⟨59, "DU/2007/232"⟩, ⟨60, "DU/2014/1111"⟩, ⟨72, "DU/1998/94"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_1199
