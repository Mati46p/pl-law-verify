import PlLaw.Ext

/-! DU/2014/1856: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_1856
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/2001/1067" => .uchylony
  | "DU/2001/1229" => .uchylony
  | "DU/2004/1206" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2012/145" => .uchylony
  | "DU/2014/1111" => .uchylony
  | "DU/2014/1199" => .obowiazujacy
  | "DU/2014/1448" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/2004/1206"⟩, ⟨11, "DU/1974/141"⟩, ⟨16, "DU/2014/1199"⟩, ⟨16, "DU/2008/1505"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2001/1067"⟩, ⟨3, "DU/2012/145"⟩, ⟨3, "DU/2001/1229"⟩, ⟨8, "DU/2014/1448"⟩, ⟨16, "DU/2014/1111"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_1856
