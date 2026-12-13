import PlLaw.Ext

/-! DU/2022/1374: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1374
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/147" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2019/2204" => .uchylony
  | "DU/2021/1177" => .obowiazujacy
  | "DU/2021/1607" => .uchylony
  | "DU/2021/1978" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2022/872" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2021/1177"⟩, ⟨0, "DU/2021/1978"⟩, ⟨0, "DU/2022/872"⟩, ⟨0, "DU/1982/147"⟩, ⟨3, "DU/2022/655"⟩, ⟨3, "DU/2001/1189"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/2204"⟩, ⟨3, "DU/2021/1607"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1374
