import PlLaw.Ext

/-! DU/2023/535: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_535
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1999/549" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/1493" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2019/1622" => .obowiazujacy
  | "DU/2021/1214" => .uchylony
  | "DU/2021/1249" => .uchylony
  | "DU/2021/1805" => .uchylony
  | "DU/2021/2268" => .uchylony
  | "DU/2021/2490" => .obowiazujacy
  | "DU/2022/1" => .obowiazujacy
  | "DU/2022/1375" => .uchylony
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2022/1700" => .obowiazujacy
  | "DU/2022/1855" => .obowiazujacy
  | "DU/2022/2140" => .obowiazujacy
  | "DU/2022/2151" => .uchylony
  | "DU/2022/2311" => .obowiazujacy
  | "DU/2022/2516" => .uchylony
  | "DU/2022/2581" => .obowiazujacy
  | "DU/2022/2582" => .obowiazujacy
  | "DU/2022/2600" => .obowiazujacy
  | "DU/2022/447" => .uchylony
  | "DU/2022/655" => .obowiazujacy
  | "DU/2022/931" => .uchylony
  | "DU/2023/156" => .uchylony
  | "DU/2023/165" => .uchylony
  | "DU/2023/171" => .uchylony
  | "DU/2023/185" => .obowiazujacy
  | "DU/2023/240" => .obowiazujacy
  | "DU/2023/289" => .obowiazujacy
  | "DU/2023/347" => .obowiazujacy
  | "DU/2023/403" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2023/289"⟩, ⟨0, "DU/2005/1493"⟩, ⟨55, "DU/1964/296"⟩, ⟨59, "DU/2022/2311"⟩, ⟨59, "DU/2022/2581"⟩, ⟨59, "DU/2022/2600"⟩, ⟨59, "DU/2023/289"⟩, ⟨59, "DU/1971/114"⟩, ⟨62, "DU/2023/240"⟩, ⟨62, "DU/1982/230"⟩, ⟨63, "DU/2022/2600"⟩, ⟨63, "DU/2023/185"⟩, ⟨63, "DU/2023/240"⟩, ⟨63, "DU/2023/289"⟩, ⟨63, "DU/2023/347"⟩, ⟨63, "DU/1990/179"⟩, ⟨71, "DU/2022/1855"⟩, ⟨71, "DU/2022/2582"⟩, ⟨71, "DU/2022/2600"⟩, ⟨71, "DU/2023/289"⟩, ⟨71, "DU/1997/555"⟩, ⟨72, "DU/1999/549"⟩, ⟨76, "DU/2022/655"⟩, ⟨76, "DU/2022/1488"⟩, ⟨76, "DU/2022/2600"⟩, ⟨76, "DU/2023/289"⟩, ⟨76, "DU/2001/1353"⟩, ⟨89, "DU/2004/535"⟩, ⟨92, "DU/2004/593"⟩, ⟨95, "DU/2022/1700"⟩, ⟨95, "DU/2022/2140"⟩, ⟨95, "DU/2023/403"⟩, ⟨95, "DU/2011/887"⟩, ⟨99, "DU/2019/1622"⟩, ⟨99, "DU/2022/1"⟩, ⟨99, "DU/2021/2490"⟩, ⟨100, "DU/2023/289"⟩, ⟨102, "DU/1997/555"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/1249"⟩, ⟨55, "DU/2021/1805"⟩, ⟨59, "DU/2022/2151"⟩, ⟨62, "DU/2023/165"⟩, ⟨63, "DU/2023/171"⟩, ⟨71, "DU/2022/1375"⟩, ⟨72, "DU/2022/2516"⟩, ⟨76, "DU/2021/1214"⟩, ⟨89, "DU/2022/931"⟩, ⟨92, "DU/2021/2268"⟩, ⟨95, "DU/2022/447"⟩, ⟨99, "DU/2023/156"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_535
