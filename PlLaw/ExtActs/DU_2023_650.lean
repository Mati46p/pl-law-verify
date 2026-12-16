import PlLaw.Ext

/-! DU/2023/650: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_650
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2017/2217" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2022/2527" => .uchylony
  | "DU/2023/1465" => .uchylony
  | "DU/2023/2465" => .uchylony
  | "DU/2023/650" => .obowiazujacy
  | "DU/2024/146" => .uchylony
  | "DU/2024/572" => .uchylony
  | "DU/2024/581" => .obowiazujacy
  | "DU/2024/799" => .uchylony
  | "DU/2024/858" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/650"⟩, ⟨0, "DU/2024/414"⟩, ⟨0, "DU/2000/718"⟩, ⟨2, "DU/2023/650"⟩, ⟨3, "DU/2024/414"⟩, ⟨14, "DU/2011/657"⟩, ⟨18, "DU/2017/2217"⟩, ⟨21, "DU/2024/858"⟩, ⟨21, "DU/2004/2135"⟩, ⟨25, "DU/2004/2135"⟩, ⟨27, "DU/2011/654"⟩, ⟨28, "DU/2017/2217"⟩, ⟨29, "DU/2004/2135"⟩, ⟨30, "DU/2011/657"⟩, ⟨32, "DU/2004/2135"⟩, ⟨33, "DU/2004/2135"⟩, ⟨34, "DU/2004/2135"⟩, ⟨46, "DU/2011/654"⟩, ⟨51, "DU/2004/2135"⟩, ⟨120, "DU/1960/168"⟩, ⟨130, "DU/1960/168"⟩, ⟨131, "DU/1960/168"⟩, ⟨135, "DU/2004/2135"⟩, ⟨137, "DU/2004/2135"⟩, ⟨170, "DU/2011/657"⟩, ⟨177, "DU/2024/581"⟩, ⟨177, "DU/2009/417"⟩, ⟨186, "DU/2004/2135"⟩, ⟨197, "DU/2004/2135"⟩, ⟨198, "DU/2011/657"⟩, ⟨209, "DU/2011/657"⟩, ⟨219, "DU/2004/2135"⟩, ⟨222, "DU/2011/657"⟩, ⟨243, "DU/2011/657"⟩, ⟨244, "DU/2011/657"⟩, ⟨246, "DU/2004/2135"⟩, ⟨249, "DU/2011/654"⟩, ⟨254, "DU/2011/657"⟩, ⟨255, "DU/2011/654"⟩, ⟨256, "DU/2011/654"⟩, ⟨258, "DU/2011/657"⟩, ⟨259, "DU/2011/657"⟩, ⟨261, "DU/2004/2135"⟩, ⟨264, "DU/2011/657"⟩, ⟨279, "DU/2004/2135"⟩, ⟨330, "DU/2024/878"⟩, ⟨330, "DU/1974/141"⟩, ⟨376, "DU/2009/417"⟩, ⟨380, "DU/2017/2217"⟩, ⟨386, "DU/2009/417"⟩, ⟨387, "DU/2009/417"⟩, ⟨413, "DU/2004/2135"⟩, ⟨413, "DU/2011/657"⟩, ⟨441, "DU/2004/2135"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨14, "DU/2023/2465"⟩, ⟨18, "DU/2022/2527"⟩, ⟨21, "DU/2024/146"⟩, ⟨27, "DU/2024/799"⟩, ⟨120, "DU/2024/572"⟩, ⟨330, "DU/2023/1465"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_650
