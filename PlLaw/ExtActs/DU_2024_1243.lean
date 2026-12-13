import PlLaw.Ext

/-! DU/2024/1243: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_1243
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/117" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2002/1674" => .obowiazujacy
  | "DU/2004/1252" => .obowiazujacy
  | "DU/2008/1656" => .obowiazujacy
  | "DU/2009/800" => .obowiazujacy
  | "DU/2020/984" => .uchylony
  | "DU/2022/2189" => .uchylony
  | "DU/2023/1100" => .uchylony
  | "DU/2023/1251" => .uchylony
  | "DU/2023/1429" => .obowiazujacy
  | "DU/2023/164" => .uchylony
  | "DU/2023/1667" => .obowiazujacy
  | "DU/2023/1672" => .obowiazujacy
  | "DU/2023/1999" => .uchylony
  | "DU/2024/1121" => .uchylony
  | "DU/2024/242" => .uchylony
  | "DU/2024/245" => .uchylony
  | "DU/2024/497" => .uchylony
  | "DU/2024/834" => .obowiazujacy
  | "DU/2024/858" => .obowiazujacy
  | "DU/2024/863" => .obowiazujacy
  | "DU/2024/90" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2023/1429"⟩, ⟨0, "DU/2023/1672"⟩, ⟨0, "DU/2024/834"⟩, ⟨0, "DU/2024/858"⟩, ⟨0, "DU/1998/1118"⟩, ⟨6, "DU/1974/117"⟩, ⟨10, "DU/1991/24"⟩, ⟨17, "DU/1994/36"⟩, ⟨22, "DU/1994/214"⟩, ⟨28, "DU/2024/863"⟩, ⟨28, "DU/1998/887"⟩, ⟨32, "DU/2002/1673"⟩, ⟨35, "DU/2002/1674"⟩, ⟨36, "DU/2004/1252"⟩, ⟨37, "DU/2023/1667"⟩, ⟨37, "DU/2008/1656"⟩, ⟨40, "DU/2009/800"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/1251"⟩, ⟨6, "DU/2023/1100"⟩, ⟨10, "DU/2024/90"⟩, ⟨17, "DU/2024/242"⟩, ⟨22, "DU/2024/1121"⟩, ⟨28, "DU/2024/497"⟩, ⟨32, "DU/2022/2189"⟩, ⟨35, "DU/2020/984"⟩, ⟨36, "DU/2023/1999"⟩, ⟨37, "DU/2023/164"⟩, ⟨40, "DU/2024/245"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_1243
