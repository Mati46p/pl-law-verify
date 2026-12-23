import PlLaw.Ext

/-! DU/2018/848: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_848
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2011/714" => .obowiazujacy
  | "DU/2018/106" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/23" => .uchylony
  | "DU/2018/3" => .obowiazujacy
  | "DU/2018/389" => .uchylony
  | "DU/2018/5" => .obowiazujacy
  | "DU/2018/650" => .obowiazujacy
  | "DU/2018/771" => .obowiazujacy
  | "DU/2018/847" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/3"⟩, ⟨0, "DU/2018/5"⟩, ⟨0, "DU/2018/106"⟩, ⟨0, "DU/2018/138"⟩, ⟨0, "DU/2018/771"⟩, ⟨0, "DU/2001/1070"⟩, ⟨12, "DU/2011/714"⟩, ⟨17, "DU/2018/5"⟩, ⟨17, "DU/2018/650"⟩, ⟨17, "DU/2018/771"⟩, ⟨17, "DU/2018/847"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/23"⟩, ⟨12, "DU/2018/389"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_848
