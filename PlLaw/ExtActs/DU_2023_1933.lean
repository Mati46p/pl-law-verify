import PlLaw.Ext

/-! DU/2023/1933: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1933
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1994/600" => .obowiazujacy
  | "DU/2003/592" => .obowiazujacy
  | "DU/2017/623" => .obowiazujacy
  | "DU/2022/2329" => .uchylony
  | "DU/2022/2569" => .uchylony
  | "DU/2023/1308" => .uchylony
  | "DU/2023/1356" => .uchylony
  | "DU/2023/1463" => .obowiazujacy
  | "DU/2023/1604" => .obowiazujacy
  | "DU/2023/1605" => .uchylony
  | "DU/2023/1615" => .obowiazujacy
  | "DU/2023/1688" => .obowiazujacy
  | "DU/2023/1890" => .obowiazujacy
  | "DU/2023/326" => .obowiazujacy
  | "DU/2023/412" => .obowiazujacy
  | "DU/2023/595" => .obowiazujacy
  | "DU/2023/967" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2023/967"⟩, ⟨0, "DU/2023/1463"⟩, ⟨0, "DU/2023/1688"⟩, ⟨0, "DU/1991/464"⟩, ⟨48, "DU/2023/1615"⟩, ⟨48, "DU/2023/1890"⟩, ⟨48, "DU/1964/93"⟩, ⟨49, "DU/2023/1688"⟩, ⟨49, "DU/1991/444"⟩, ⟨52, "DU/2023/326"⟩, ⟨52, "DU/2023/412"⟩, ⟨52, "DU/2023/595"⟩, ⟨52, "DU/2023/1688"⟩, ⟨52, "DU/2023/1890"⟩, ⟨52, "DU/2003/592"⟩, ⟨58, "DU/2023/326"⟩, ⟨71, "DU/2023/326"⟩, ⟨95, "DU/2023/326"⟩, ⟨120, "DU/2017/623"⟩, ⟨133, "DU/2023/1604"⟩, ⟨133, "DU/1994/600"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/2329"⟩, ⟨48, "DU/2023/1605"⟩, ⟨49, "DU/2023/1356"⟩, ⟨52, "DU/2022/2569"⟩, ⟨120, "DU/2023/1308"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1933
