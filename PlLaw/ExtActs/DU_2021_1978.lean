import PlLaw.Ext

/-! DU/2021/1978: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_1978
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/147" => .obowiazujacy
  | "DU/2010/1131" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2014/1741" => .obowiazujacy
  | "DU/2019/2204" => .uchylony
  | "DU/2021/1000" => .obowiazujacy
  | "DU/2021/1177" => .obowiazujacy
  | "DU/2021/1641" => .obowiazujacy
  | "DU/2021/510" => .uchylony
  | "DU/2021/709" => .uchylony
  | "DU/2021/816" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2021/1000"⟩, ⟨0, "DU/2010/1131"⟩, ⟨8, "DU/2021/1177"⟩, ⟨8, "DU/1982/147"⟩, ⟨9, "DU/2021/1000"⟩, ⟨9, "DU/2021/1641"⟩, ⟨9, "DU/2010/1427"⟩, ⟨28, "DU/2014/1741"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/816"⟩, ⟨8, "DU/2019/2204"⟩, ⟨9, "DU/2021/510"⟩, ⟨28, "DU/2021/709"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_1978
