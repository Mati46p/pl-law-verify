import PlLaw.Ext

/-! DU/2015/397: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_397
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2015/397" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/908" => .uchylony
  | "DU/2021/1805" => .uchylony
  | "DU/2022/1360" => .uchylony
  | "DU/2022/2337" => .obowiazujacy
  | "DU/2022/2339" => .obowiazujacy
  | "DU/2022/2375" => .obowiazujacy
  | "DU/2022/479" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2022/2375"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2015/397"⟩, ⟨1, "DU/2022/2375"⟩, ⟨11, "DU/2022/2375"⟩, ⟨28, "DU/2022/2337"⟩, ⟨28, "DU/2022/2339"⟩, ⟨28, "DU/1964/93"⟩, ⟨54, "DU/1964/93"⟩, ⟨59, "DU/1966/151"⟩, ⟨61, "DU/1964/296"⟩, ⟨69, "DU/1964/93"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/908"⟩, ⟨28, "DU/2022/1360"⟩, ⟨59, "DU/2022/479"⟩, ⟨61, "DU/2021/1805"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_397
