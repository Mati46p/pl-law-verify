import PlLaw.Ext

/-! DU/2022/2014: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_2014
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2021/1805" => .uchylony
  | "DU/2022/1009" => .uchylony
  | "DU/2022/1634" => .uchylony
  | "DU/2022/2014" => .obowiazujacy
  | "DU/2022/2015" => .obowiazujacy
  | "DU/2022/2561" => .uchylony
  | "DU/2022/2674" => .obowiazujacy
  | "DU/2022/2770" => .obowiazujacy
  | "DU/2023/605" => .obowiazujacy
  | "DU/2023/650" => .obowiazujacy
  | "DU/2023/658" => .obowiazujacy
  | "DU/2023/702" => .uchylony
  | "DU/2023/735" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2022/2014"⟩, ⟨0, "DU/2022/2015"⟩, ⟨0, "DU/2000/718"⟩, ⟨2, "DU/2022/2014"⟩, ⟨3, "DU/2022/2015"⟩, ⟨5, "DU/1998/887"⟩, ⟨43, "DU/1964/296"⟩, ⟨43, "DU/1998/887"⟩, ⟨49, "DU/2009/1240"⟩, ⟨69, "DU/1998/887"⟩, ⟨78, "DU/2022/2674"⟩, ⟨78, "DU/2022/2770"⟩, ⟨78, "DU/2023/605"⟩, ⟨78, "DU/2023/650"⟩, ⟨78, "DU/2023/658"⟩, ⟨78, "DU/2004/2135"⟩, ⟨89, "DU/1998/887"⟩, ⟨97, "DU/2004/1291"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨5, "DU/2022/1009"⟩, ⟨43, "DU/2021/1805"⟩, ⟨45, "DU/2023/735"⟩, ⟨45, "DU/2004/1001"⟩, ⟨49, "DU/2022/1634"⟩, ⟨78, "DU/2022/2561"⟩, ⟨97, "DU/2023/702"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_2014
