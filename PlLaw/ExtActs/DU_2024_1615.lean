import PlLaw.Ext

/-! DU/2024/1615: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_1615
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2003/1268" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2018/2192" => .obowiazujacy
  | "DU/2019/1622" => .obowiazujacy
  | "DU/2023/1407" => .obowiazujacy
  | "DU/2023/1993" => .uchylony
  | "DU/2023/2194" => .uchylony
  | "DU/2023/2505" => .uchylony
  | "DU/2024/1089" => .obowiazujacy
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/1243" => .obowiazujacy
  | "DU/2024/1246" => .obowiazujacy
  | "DU/2024/146" => .uchylony
  | "DU/2024/1572" => .obowiazujacy
  | "DU/2024/1593" => .obowiazujacy
  | "DU/2024/226" => .uchylony
  | "DU/2024/256" => .uchylony
  | "DU/2024/296" => .uchylony
  | "DU/2024/323" => .uchylony
  | "DU/2024/497" => .uchylony
  | "DU/2024/858" => .obowiazujacy
  | "DU/2024/859" => .obowiazujacy
  | "DU/2024/863" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2003/1268"⟩, ⟨21, "DU/1966/151"⟩, ⟨22, "DU/1991/350"⟩, ⟨26, "DU/2024/863"⟩, ⟨26, "DU/2024/1243"⟩, ⟨26, "DU/1998/887"⟩, ⟨27, "DU/2024/858"⟩, ⟨27, "DU/2003/2255"⟩, ⟨30, "DU/2024/858"⟩, ⟨30, "DU/2024/1222"⟩, ⟨30, "DU/2024/1593"⟩, ⟨30, "DU/2004/2135"⟩, ⟨31, "DU/2007/1378"⟩, ⟨34, "DU/2024/863"⟩, ⟨34, "DU/2024/1089"⟩, ⟨34, "DU/2024/1572"⟩, ⟨34, "DU/2018/2192"⟩, ⟨37, "DU/2023/1407"⟩, ⟨47, "DU/2024/859"⟩, ⟨47, "DU/2024/1246"⟩, ⟨47, "DU/2019/1622"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/2194"⟩, ⟨21, "DU/2023/2505"⟩, ⟨22, "DU/2024/226"⟩, ⟨26, "DU/2024/497"⟩, ⟨27, "DU/2024/323"⟩, ⟨30, "DU/2024/146"⟩, ⟨31, "DU/2023/1993"⟩, ⟨34, "DU/2024/296"⟩, ⟨47, "DU/2024/256"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_1615
