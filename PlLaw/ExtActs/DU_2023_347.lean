import PlLaw.Ext

/-! DU/2023/347: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_347
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/710" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/729" => .obowiazujacy
  | "DU/2019/1635" => .obowiazujacy
  | "DU/2020/1610" => .obowiazujacy
  | "DU/2022/1061" => .uchylony
  | "DU/2022/1328" => .uchylony
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2022/1626" => .uchylony
  | "DU/2022/1727" => .uchylony
  | "DU/2022/1900" => .uchylony
  | "DU/2022/1969" => .uchylony
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2022/2305" => .uchylony
  | "DU/2022/2470" => .uchylony
  | "DU/2022/2476" => .obowiazujacy
  | "DU/2022/2528" => .uchylony
  | "DU/2022/2600" => .obowiazujacy
  | "DU/2022/557" => .uchylony
  | "DU/2022/655" => .obowiazujacy
  | "DU/2022/813" => .uchylony
  | "DU/2023/171" => .uchylony
  | "DU/2023/185" => .obowiazujacy
  | "DU/2023/240" => .obowiazujacy
  | "DU/2023/289" => .obowiazujacy
  | "DU/2023/66" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2022/2600"⟩, ⟨0, "DU/2023/185"⟩, ⟨0, "DU/2023/240"⟩, ⟨0, "DU/2023/289"⟩, ⟨0, "DU/1990/179"⟩, ⟨7, "DU/1990/462"⟩, ⟨15, "DU/2023/240"⟩, ⟨15, "DU/1991/400"⟩, ⟨24, "DU/1994/36"⟩, ⟨25, "DU/2022/2476"⟩, ⟨25, "DU/1994/214"⟩, ⟨30, "DU/2022/1488"⟩, ⟨30, "DU/2022/2185"⟩, ⟨30, "DU/2023/240"⟩, ⟨30, "DU/2002/676"⟩, ⟨33, "DU/2023/240"⟩, ⟨33, "DU/2006/708"⟩, ⟨36, "DU/2006/710"⟩, ⟨39, "DU/2023/240"⟩, ⟨39, "DU/2010/523"⟩, ⟨42, "DU/2016/1947"⟩, ⟨43, "DU/2022/2600"⟩, ⟨43, "DU/2023/240"⟩, ⟨43, "DU/2018/138"⟩, ⟨47, "DU/2023/240"⟩, ⟨47, "DU/2018/729"⟩, ⟨52, "DU/2019/1635"⟩, ⟨52, "DU/2020/1610"⟩, ⟨55, "DU/2020/1610"⟩, ⟨56, "DU/2022/655"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/171"⟩, ⟨7, "DU/2022/1061"⟩, ⟨15, "DU/2022/1969"⟩, ⟨24, "DU/2022/2528"⟩, ⟨25, "DU/2022/1626"⟩, ⟨30, "DU/2022/557"⟩, ⟨33, "DU/2022/1900"⟩, ⟨36, "DU/2022/1328"⟩, ⟨39, "DU/2022/2470"⟩, ⟨42, "DU/2022/813"⟩, ⟨43, "DU/2023/66"⟩, ⟨47, "DU/2022/1727"⟩, ⟨56, "DU/2022/2305"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_347
