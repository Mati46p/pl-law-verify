import PlLaw.Ext

/-! DU/2015/1736: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1736
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/2001/18" => .obowiazujacy
  | "DU/2009/1694" => .uchylony
  | "DU/2011/322" => .obowiazujacy
  | "DU/2014/1502" => .uchylony
  | "DU/2014/1512" => .uchylony
  | "DU/2015/1203" => .uchylony
  | "DU/2015/1505" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/2011/322"⟩, ⟨2, "DU/1974/141"⟩, ⟨3, "DU/2015/1505"⟩, ⟨3, "DU/2001/18"⟩, ⟨9, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1, "DU/2015/1203"⟩, ⟨2, "DU/2014/1502"⟩, ⟨3, "DU/2014/1512"⟩, ⟨22, "DU/2009/1694"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1736
