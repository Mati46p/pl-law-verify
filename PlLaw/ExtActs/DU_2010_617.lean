import PlLaw.Ext

/-! DU/2010/617: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_617
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1994/83" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2006/631" => .uchylony
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/146" => .obowiazujacy
  | "DU/2010/615" => .uchylony
  | "DU/2010/620" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/2009/1240"⟩, ⟨3, "DU/2010/146"⟩, ⟨13, "DU/1974/141"⟩, ⟨53, "DU/1974/141"⟩, ⟨63, "DU/2000/306"⟩, ⟨88, "DU/1974/141"⟩, ⟨255, "DU/1994/83"⟩, ⟨274, "DU/2009/1240"⟩, ⟨276, "DU/2009/1240"⟩, ⟨278, "DU/2009/1240"⟩, ⟨300, "DU/2010/620"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨11, "DU/2010/615"⟩, ⟨106, "DU/2010/615"⟩, ⟨195, "DU/2010/615"⟩, ⟨197, "DU/2010/615"⟩, ⟨198, "DU/2010/615"⟩, ⟨201, "DU/2010/615"⟩, ⟨215, "DU/2010/615"⟩, ⟨233, "DU/2010/615"⟩, ⟨244, "DU/2010/615"⟩, ⟨247, "DU/2010/615"⟩, ⟨250, "DU/2010/615"⟩, ⟨255, "DU/2006/631"⟩, ⟨292, "DU/2010/615"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_617
