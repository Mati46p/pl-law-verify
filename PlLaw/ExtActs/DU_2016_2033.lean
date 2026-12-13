import PlLaw.Ext

/-! DU/2016/2033: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_2033
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2001/1229" => .uchylony
  | "DU/2001/627" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2015/1651" => .uchylony
  | "DU/2015/1688" => .obowiazujacy
  | "DU/2015/1936" => .obowiazujacy
  | "DU/2015/469" => .uchylony
  | "DU/2016/422" => .obowiazujacy
  | "DU/2016/672" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨149, "DU/2011/981"⟩, ⟨264, "DU/2001/627"⟩, ⟨267, "DU/2001/627"⟩, ⟨268, "DU/2001/627"⟩, ⟨294, "DU/2015/1688"⟩, ⟨294, "DU/2015/1936"⟩, ⟨294, "DU/2016/422"⟩, ⟨294, "DU/2004/880"⟩, ⟨565, "DU/2004/880"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨89, "DU/2015/469"⟩, ⟨89, "DU/2001/1229"⟩, ⟨264, "DU/2016/672"⟩, ⟨294, "DU/2015/1651"⟩, ⟨369, "DU/2001/1229"⟩, ⟨370, "DU/2001/1229"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_2033
