import PlLaw.Ext

/-! DU/2023/289: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_289
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2005/1493" => .obowiazujacy
  | "DU/2021/1214" => .uchylony
  | "DU/2021/1249" => .uchylony
  | "DU/2021/1805" => .uchylony
  | "DU/2022/1061" => .uchylony
  | "DU/2022/1125" => .uchylony
  | "DU/2022/1138" => .uchylony
  | "DU/2022/1375" => .uchylony
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2022/1700" => .obowiazujacy
  | "DU/2022/1726" => .obowiazujacy
  | "DU/2022/1855" => .obowiazujacy
  | "DU/2022/2151" => .uchylony
  | "DU/2022/2311" => .obowiazujacy
  | "DU/2022/2339" => .obowiazujacy
  | "DU/2022/2581" => .obowiazujacy
  | "DU/2022/2582" => .obowiazujacy
  | "DU/2022/2600" => .obowiazujacy
  | "DU/2022/2642" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2023/171" => .uchylony
  | "DU/2023/181" => .obowiazujacy
  | "DU/2023/185" => .obowiazujacy
  | "DU/2023/217" => .uchylony
  | "DU/2023/240" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/296"⟩, ⟨18, "DU/2022/2311"⟩, ⟨18, "DU/2022/2581"⟩, ⟨18, "DU/2022/2600"⟩, ⟨18, "DU/1971/114"⟩, ⟨19, "DU/2022/2600"⟩, ⟨19, "DU/2023/185"⟩, ⟨19, "DU/2023/240"⟩, ⟨19, "DU/1990/179"⟩, ⟨62, "DU/1990/462"⟩, ⟨66, "DU/2022/1726"⟩, ⟨66, "DU/2022/1855"⟩, ⟨66, "DU/2022/2339"⟩, ⟨66, "DU/2022/2600"⟩, ⟨66, "DU/1997/553"⟩, ⟨71, "DU/2022/1855"⟩, ⟨71, "DU/2022/2582"⟩, ⟨71, "DU/2022/2600"⟩, ⟨71, "DU/1997/555"⟩, ⟨98, "DU/2022/2642"⟩, ⟨98, "DU/2001/1070"⟩, ⟨99, "DU/2022/655"⟩, ⟨99, "DU/2022/1488"⟩, ⟨99, "DU/2022/2600"⟩, ⟨99, "DU/2001/1353"⟩, ⟨146, "DU/2023/181"⟩, ⟨146, "DU/2005/1398"⟩, ⟨149, "DU/2005/1493"⟩, ⟨153, "DU/2022/1700"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/1805"⟩, ⟨18, "DU/2022/2151"⟩, ⟨19, "DU/2023/171"⟩, ⟨62, "DU/2022/1061"⟩, ⟨66, "DU/2022/1138"⟩, ⟨71, "DU/2022/1375"⟩, ⟨98, "DU/2023/217"⟩, ⟨99, "DU/2021/1214"⟩, ⟨146, "DU/2022/1125"⟩, ⟨149, "DU/2021/1249"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_289
