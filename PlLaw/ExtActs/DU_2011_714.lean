import PlLaw.Ext

/-! DU/2011/714: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_714
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1997/753" => .obowiazujacy
  | "DU/1998/1125" => .obowiazujacy
  | "DU/1998/607" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1082" => .uchylony
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/1960/168"⟩, ⟨123, "DU/2001/1070"⟩, ⟨123, "DU/1997/753"⟩, ⟨129, "DU/2010/1228"⟩, ⟨142, "DU/2001/1070"⟩, ⟨150, "DU/1998/1125"⟩, ⟨153, "DU/2001/1070"⟩, ⟨155, "DU/2001/1070"⟩, ⟨156, "DU/1974/141"⟩, ⟨161, "DU/2009/1240"⟩, ⟨218, "DU/2001/1070"⟩, ⟨231, "DU/1998/607"⟩, ⟨249, "DU/1964/296"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨266, "DU/2001/1082"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_714
