import PlLaw.Ext

/-! DU/2015/357: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_357
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1993/78" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2005/1365" => .uchylony
  | "DU/2009/458" => .obowiazujacy
  | "DU/2011/1206" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2013/827" => .obowiazujacy
  | "DU/2014/1198" => .obowiazujacy
  | "DU/2014/7" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/425"⟩, ⟨113, "DU/1974/141"⟩, ⟨126, "DU/1993/78"⟩, ⟨172, "DU/1982/19"⟩, ⟨194, "DU/2009/458"⟩, ⟨195, "DU/2011/814"⟩, ⟨196, "DU/1991/425"⟩, ⟨203, "DU/1993/78"⟩, ⟨206, "DU/1991/425"⟩, ⟨213, "DU/2013/827"⟩, ⟨221, "DU/2014/7"⟩, ⟨231, "DU/2014/1198"⟩, ⟨232, "DU/1991/425"⟩, ⟨298, "DU/2011/1206"⟩, ⟨333, "DU/1982/19"⟩, ⟨333, "DU/2009/458"⟩, ⟨333, "DU/2014/7"⟩, ⟨333, "DU/2014/1198"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨189, "DU/2004/1001"⟩, ⟨190, "DU/2005/1365"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_357
