import PlLaw.Ext

/-! DU/2025/1235: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2025_1235
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1993/211" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/580" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2025/1235" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/2019/2019"⟩, ⟨102, "DU/2009/1240"⟩, ⟨142, "DU/2005/565"⟩, ⟨145, "DU/2005/565"⟩, ⟨146, "DU/2005/565"⟩, ⟨188, "DU/1993/211"⟩, ⟨278, "DU/1993/211"⟩, ⟨288, "DU/2016/542"⟩, ⟨302, "DU/1997/926"⟩, ⟨303, "DU/2000/580"⟩, ⟨305, "DU/2025/1235"⟩, ⟨306, "DU/2019/2019"⟩, ⟨325, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2025_1235
