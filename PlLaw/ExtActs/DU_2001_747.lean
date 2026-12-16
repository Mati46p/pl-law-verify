import PlLaw.Ext

/-! DU/2001/747: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_747
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/747" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2007/1033" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2021/170" => .obowiazujacy
  | "DU/2022/470" => .uchylony
  | "DU/2023/1478" => .uchylony
  | "DU/2023/1550" => .uchylony
  | "DU/2023/1688" => .obowiazujacy
  | "DU/2023/1890" => .obowiazujacy
  | "DU/2023/1963" => .obowiazujacy
  | "DU/2023/2029" => .obowiazujacy
  | "DU/2023/2505" => .uchylony
  | "DU/2023/2760" => .obowiazujacy
  | "DU/2023/537" => .uchylony
  | "DU/2024/105" => .obowiazujacy
  | "DU/2024/236" => .uchylony
  | "DU/2024/307" => .uchylony
  | "DU/2024/572" => .uchylony
  | "DU/2024/725" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/1688"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2001/747"⟩, ⟨1, "DU/2023/1688"⟩, ⟨15, "DU/2018/646"⟩, ⟨21, "DU/2023/1688"⟩, ⟨21, "DU/2023/1890"⟩, ⟨21, "DU/2023/1963"⟩, ⟨21, "DU/2023/2029"⟩, ⟨21, "DU/2024/105"⟩, ⟨21, "DU/2017/1566"⟩, ⟨21, "DU/2007/1033"⟩, ⟨57, "DU/1964/93"⟩, ⟨178, "DU/2018/649"⟩, ⟨193, "DU/2005/565"⟩, ⟨208, "DU/2021/170"⟩, ⟨208, "DU/2018/1629"⟩, ⟨209, "DU/2018/1629"⟩, ⟨245, "DU/2018/646"⟩, ⟨276, "DU/1994/414"⟩, ⟨279, "DU/1994/414"⟩, ⟨304, "DU/2017/1566"⟩, ⟨390, "DU/2017/1566"⟩, ⟨462, "DU/1960/168"⟩, ⟨478, "DU/1964/296"⟩, ⟨507, "DU/2023/2760"⟩, ⟨507, "DU/1966/151"⟩, ⟨509, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/537"⟩, ⟨15, "DU/2024/236"⟩, ⟨21, "DU/2023/1478"⟩, ⟨178, "DU/2022/470"⟩, ⟨193, "DU/2024/307"⟩, ⟨276, "DU/2024/725"⟩, ⟨462, "DU/2024/572"⟩, ⟨478, "DU/2023/1550"⟩, ⟨507, "DU/2023/2505"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_747
