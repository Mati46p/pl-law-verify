import PlLaw.Ext

/-! DU/2021/1559: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_1559
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/152" => .obowiazujacy
  | "DU/2001/1083" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | "DU/2015/1994" => .obowiazujacy
  | "DU/2019/399" => .obowiazujacy
  | "DU/2019/447" => .obowiazujacy
  | "DU/2021/97" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/447"⟩, ⟨28, "DU/1997/152"⟩, ⟨32, "DU/2004/2135"⟩, ⟨35, "DU/2006/1410"⟩, ⟨42, "DU/2011/696"⟩, ⟨43, "DU/2011/1039"⟩, ⟨46, "DU/2015/1994"⟩, ⟨49, "DU/2019/399"⟩, ⟨50, "DU/2021/97"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨29, "DU/2001/1083"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_1559
