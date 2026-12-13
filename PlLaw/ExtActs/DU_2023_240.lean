import PlLaw.Ext

/-! DU/2023/240: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_240
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2006/708" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2016/177" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/729" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2021/2095" => .uchylony
  | "DU/2022/1061" => .uchylony
  | "DU/2022/1115" => .obowiazujacy
  | "DU/2022/1247" => .uchylony
  | "DU/2022/1259" => .obowiazujacy
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2022/1510" => .uchylony
  | "DU/2022/1700" => .obowiazujacy
  | "DU/2022/1727" => .uchylony
  | "DU/2022/1855" => .obowiazujacy
  | "DU/2022/1900" => .uchylony
  | "DU/2022/1969" => .uchylony
  | "DU/2022/2140" => .obowiazujacy
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2022/2470" => .uchylony
  | "DU/2022/2582" => .obowiazujacy
  | "DU/2022/2600" => .obowiazujacy
  | "DU/2022/557" => .uchylony
  | "DU/2022/690" => .uchylony
  | "DU/2022/813" => .uchylony
  | "DU/2023/100" => .uchylony
  | "DU/2023/165" => .uchylony
  | "DU/2023/171" => .uchylony
  | "DU/2023/185" => .obowiazujacy
  | "DU/2023/66" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2022/1700"⟩, ⟨0, "DU/2022/2140"⟩, ⟨0, "DU/1974/141"⟩, ⟨9, "DU/1982/230"⟩, ⟨12, "DU/2022/2600"⟩, ⟨12, "DU/2023/185"⟩, ⟨12, "DU/1990/179"⟩, ⟨15, "DU/1974/141"⟩, ⟨16, "DU/2022/1115"⟩, ⟨16, "DU/2022/1855"⟩, ⟨16, "DU/2022/2600"⟩, ⟨16, "DU/2023/185"⟩, ⟨16, "DU/1990/462"⟩, ⟨19, "DU/1974/141"⟩, ⟨20, "DU/1991/400"⟩, ⟨23, "DU/2023/173"⟩, ⟨23, "DU/1997/776"⟩, ⟨27, "DU/2022/1488"⟩, ⟨27, "DU/2022/2185"⟩, ⟨27, "DU/2002/676"⟩, ⟨29, "DU/1974/141"⟩, ⟨31, "DU/2006/708"⟩, ⟨33, "DU/1974/141"⟩, ⟨34, "DU/2010/523"⟩, ⟨37, "DU/2022/1259"⟩, ⟨37, "DU/2022/2582"⟩, ⟨37, "DU/2016/177"⟩, ⟨38, "DU/2016/1947"⟩, ⟨39, "DU/2022/2600"⟩, ⟨39, "DU/2018/138"⟩, ⟨41, "DU/1974/141"⟩, ⟨43, "DU/2018/729"⟩, ⟨47, "DU/2020/374"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/1510"⟩, ⟨9, "DU/2023/165"⟩, ⟨12, "DU/2023/171"⟩, ⟨16, "DU/2022/1061"⟩, ⟨20, "DU/2022/1969"⟩, ⟨23, "DU/2023/100"⟩, ⟨27, "DU/2022/557"⟩, ⟨30, "DU/2022/690"⟩, ⟨30, "DU/2004/1001"⟩, ⟨31, "DU/2022/1900"⟩, ⟨34, "DU/2022/2470"⟩, ⟨37, "DU/2022/1247"⟩, ⟨38, "DU/2022/813"⟩, ⟨39, "DU/2023/66"⟩, ⟨43, "DU/2022/1727"⟩, ⟨47, "DU/2021/2095"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_240
