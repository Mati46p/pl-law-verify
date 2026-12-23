import PlLaw.Ext

/-! DU/2023/1667: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1667
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2008/1656" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/2207" => .uchylony
  | "DU/2022/2647" => .uchylony
  | "DU/2023/1270" => .uchylony
  | "DU/2023/1273" => .obowiazujacy
  | "DU/2023/1407" => .obowiazujacy
  | "DU/2023/1429" => .obowiazujacy
  | "DU/2023/1550" => .uchylony
  | "DU/2023/1605" => .uchylony
  | "DU/2023/1606" => .obowiazujacy
  | "DU/2023/1615" => .obowiazujacy
  | "DU/2023/164" => .uchylony
  | "DU/2023/1641" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2008/1656"⟩, ⟨10, "DU/2023/1429"⟩, ⟨10, "DU/2023/1606"⟩, ⟨10, "DU/2023/1615"⟩, ⟨10, "DU/1964/296"⟩, ⟨13, "DU/1991/350"⟩, ⟨14, "DU/2002/1679"⟩, ⟨26, "DU/2019/2019"⟩, ⟨31, "DU/2023/1273"⟩, ⟨31, "DU/2023/1407"⟩, ⟨31, "DU/2023/1429"⟩, ⟨31, "DU/2023/1641"⟩, ⟨31, "DU/2009/1240"⟩, ⟨35, "DU/2019/2019"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/164"⟩, ⟨10, "DU/2023/1550"⟩, ⟨13, "DU/2022/2647"⟩, ⟨14, "DU/2020/2207"⟩, ⟨26, "DU/2023/1605"⟩, ⟨31, "DU/2023/1270"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1667
