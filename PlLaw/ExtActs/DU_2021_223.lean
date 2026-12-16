import PlLaw.Ext

/-! DU/2021/223: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_223
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/95" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2018/1540" => .obowiazujacy
  | "DU/2018/1716" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2021/2158" => .uchylony
  | "DU/2021/223" => .obowiazujacy
  | "DU/2021/485" => .uchylony
  | "DU/2022/1526" => .uchylony
  | "DU/2022/1561" => .obowiazujacy
  | "DU/2023/1114" => .obowiazujacy
  | "DU/2023/28" => .obowiazujacy
  | "DU/2023/40" => .uchylony
  | "DU/2023/572" => .obowiazujacy
  | "DU/2023/904" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2021/223"⟩, ⟨0, "DU/2022/1561"⟩, ⟨0, "DU/2000/718"⟩, ⟨2, "DU/2021/223"⟩, ⟨3, "DU/2022/1561"⟩, ⟨20, "DU/2023/572"⟩, ⟨20, "DU/1990/95"⟩, ⟨21, "DU/2023/572"⟩, ⟨21, "DU/1998/578"⟩, ⟨42, "DU/2018/1716"⟩, ⟨43, "DU/2022/1561"⟩, ⟨43, "DU/2023/1114"⟩, ⟨43, "DU/2018/1540"⟩, ⟨51, "DU/2023/28"⟩, ⟨51, "DU/2015/1777"⟩, ⟨61, "DU/1990/95"⟩, ⟨61, "DU/1998/578"⟩, ⟨131, "DU/2018/1540"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨20, "DU/2023/40"⟩, ⟨21, "DU/2022/1526"⟩, ⟨42, "DU/2023/904"⟩, ⟨43, "DU/2021/2158"⟩, ⟨51, "DU/2021/485"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_223
