import PlLaw.Ext

/-! DU/2021/2290: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_2290
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/31" => .obowiazujacy
  | "DU/2019/1170" => .uchylony
  | "DU/2021/1535" => .obowiazujacy
  | "DU/2021/1558" => .obowiazujacy
  | "DU/2021/1621" => .obowiazujacy
  | "DU/2021/2192" => .obowiazujacy
  | "DU/2021/266" => .uchylony
  | "DU/2021/401" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2021/1535"⟩, ⟨2, "DU/2021/1621"⟩, ⟨2, "DU/1991/24"⟩, ⟨15, "DU/2021/401"⟩, ⟨15, "DU/2021/1558"⟩, ⟨15, "DU/2021/2192"⟩, ⟨15, "DU/1991/31"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2, "DU/2021/266"⟩, ⟨15, "DU/2019/1170"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_2290
