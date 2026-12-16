import PlLaw.Ext

/-! DU/2019/1078: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1078
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2017/2217" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2019/1078" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨23, "DU/2006/1410"⟩, ⟨24, "DU/2017/59"⟩, ⟨45, "DU/2004/2135"⟩, ⟨55, "DU/2009/417"⟩, ⟨58, "DU/2009/417"⟩, ⟨60, "DU/2009/417"⟩, ⟨62, "DU/2004/2135"⟩, ⟨68, "DU/2004/2135"⟩, ⟨72, "DU/2004/2135"⟩, ⟨80, "DU/2017/59"⟩, ⟨81, "DU/2011/654"⟩, ⟨89, "DU/2017/2217"⟩, ⟨96, "DU/2004/2135"⟩, ⟨147, "DU/2009/417"⟩, ⟨148, "DU/2009/417"⟩, ⟨156, "DU/2004/2135"⟩, ⟨158, "DU/2019/1078"⟩, ⟨159, "DU/2019/1078"⟩, ⟨160, "DU/2017/59"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1078
