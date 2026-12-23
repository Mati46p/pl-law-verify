import PlLaw.Ext

/-! DU/2021/1992: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_1992
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/461" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2003/721" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/1990/461"⟩, ⟨3, "DU/1994/414"⟩, ⟨5, "DU/1994/414"⟩, ⟨6, "DU/1997/741"⟩, ⟨54, "DU/2019/2019"⟩, ⟨55, "DU/2009/1240"⟩, ⟨55, "DU/2019/2019"⟩, ⟨66, "DU/1997/741"⟩, ⟨69, "DU/1990/461"⟩, ⟨76, "DU/2009/1240"⟩, ⟨79, "DU/2003/721"⟩, ⟨82, "DU/2003/721"⟩, ⟨83, "DU/2003/721"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_1992
