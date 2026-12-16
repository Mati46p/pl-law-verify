import PlLaw.Ext

/-! DU/1998/1117: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1998_1117
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1951/28" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1998/1117" => .obowiazujacy
  | "DU/1998/119" => .uchylony
  | "DU/2000/718" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/1203" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/1920" => .uchylony
  | "DU/2021/396" => .uchylony
  | "DU/2022/1510" => .uchylony
  | "DU/2022/1634" => .uchylony
  | "DU/2022/1700" => .obowiazujacy
  | "DU/2022/2140" => .obowiazujacy
  | "DU/2022/2205" => .uchylony
  | "DU/2022/2305" => .uchylony
  | "DU/2022/2561" => .uchylony
  | "DU/2022/2674" => .obowiazujacy
  | "DU/2022/2770" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2023/240" => .obowiazujacy
  | "DU/2023/347" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2022/655"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1998/1117"⟩, ⟨1, "DU/2022/655"⟩, ⟨37, "DU/2022/1700"⟩, ⟨37, "DU/2022/2140"⟩, ⟨37, "DU/2023/240"⟩, ⟨37, "DU/1974/141"⟩, ⟨43, "DU/1951/28"⟩, ⟨82, "DU/2022/2674"⟩, ⟨82, "DU/2022/2770"⟩, ⟨82, "DU/2004/2135"⟩, ⟨85, "DU/2023/347"⟩, ⟨85, "DU/2022/655"⟩, ⟨87, "DU/2011/1203"⟩, ⟨93, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/396"⟩, ⟨37, "DU/2022/1510"⟩, ⟨43, "DU/2020/1920"⟩, ⟨82, "DU/2022/2561"⟩, ⟨85, "DU/2022/2305"⟩, ⟨87, "DU/2022/2205"⟩, ⟨93, "DU/2022/1634"⟩, ⟨117, "DU/1998/119"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1998_1117
