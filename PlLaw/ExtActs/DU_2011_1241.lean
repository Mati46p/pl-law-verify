import PlLaw.Ext

/-! DU/2011/1241: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_1241
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2011/1241" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2021/2490" => .obowiazujacy
  | "DU/2022/1124" => .uchylony
  | "DU/2022/1138" => .uchylony
  | "DU/2022/1425" => .uchylony
  | "DU/2022/1510" => .uchylony
  | "DU/2022/1700" => .obowiazujacy
  | "DU/2022/1720" => .uchylony
  | "DU/2022/1726" => .obowiazujacy
  | "DU/2022/1733" => .obowiazujacy
  | "DU/2022/1855" => .obowiazujacy
  | "DU/2022/1969" => .uchylony
  | "DU/2022/2140" => .obowiazujacy
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2022/2339" => .obowiazujacy
  | "DU/2022/2375" => .obowiazujacy
  | "DU/2022/2600" => .obowiazujacy
  | "DU/2022/2705" => .obowiazujacy
  | "DU/2022/2770" => .obowiazujacy
  | "DU/2022/916" => .uchylony
  | "DU/2023/194" => .uchylony
  | "DU/2023/240" => .obowiazujacy
  | "DU/2023/289" => .obowiazujacy
  | "DU/2023/347" => .obowiazujacy
  | "DU/2023/571" => .uchylony
  | "DU/2023/641" => .obowiazujacy
  | "DU/2023/658" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2011/1241"⟩, ⟨1, "DU/2022/2705"⟩, ⟨2, "DU/2023/658"⟩, ⟨4, "DU/2022/2705"⟩, ⟨5, "DU/2023/658"⟩, ⟨22, "DU/2022/1733"⟩, ⟨22, "DU/2022/2705"⟩, ⟨22, "DU/2022/2770"⟩, ⟨22, "DU/2006/1410"⟩, ⟨24, "DU/2022/1733"⟩, ⟨24, "DU/2022/2705"⟩, ⟨24, "DU/2022/2770"⟩, ⟨24, "DU/2006/1410"⟩, ⟨25, "DU/2022/2705"⟩, ⟨26, "DU/2006/1410"⟩, ⟨28, "DU/2006/1410"⟩, ⟨29, "DU/2022/2705"⟩, ⟨49, "DU/2006/1410"⟩, ⟨60, "DU/2006/1410"⟩, ⟨62, "DU/2006/1410"⟩, ⟨64, "DU/2006/1410"⟩, ⟨70, "DU/2006/1410"⟩, ⟨117, "DU/2022/1700"⟩, ⟨117, "DU/2022/2140"⟩, ⟨117, "DU/2023/240"⟩, ⟨117, "DU/2023/641"⟩, ⟨117, "DU/1974/141"⟩, ⟨119, "DU/2022/1726"⟩, ⟨119, "DU/2022/1855"⟩, ⟨119, "DU/2022/2339"⟩, ⟨119, "DU/2022/2600"⟩, ⟨119, "DU/2023/289"⟩, ⟨119, "DU/1997/553"⟩, ⟨125, "DU/2023/658"⟩, ⟨125, "DU/2021/2490"⟩, ⟨145, "DU/2023/658"⟩, ⟨146, "DU/2023/240"⟩, ⟨146, "DU/2023/347"⟩, ⟨146, "DU/2023/641"⟩, ⟨146, "DU/1991/400"⟩, ⟨168, "DU/2003/873"⟩, ⟨171, "DU/2022/1726"⟩, ⟨171, "DU/2022/2185"⟩, ⟨171, "DU/2022/2375"⟩, ⟨171, "DU/2004/880"⟩, ⟨267, "DU/2006/1410"⟩, ⟨343, "DU/2001/1148"⟩, ⟨346, "DU/2006/1410"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/1425"⟩, ⟨22, "DU/2022/1720"⟩, ⟨24, "DU/2022/1720"⟩, ⟨117, "DU/2022/1510"⟩, ⟨119, "DU/2022/1138"⟩, ⟨125, "DU/2023/194"⟩, ⟨146, "DU/2022/1969"⟩, ⟨168, "DU/2023/571"⟩, ⟨171, "DU/2022/916"⟩, ⟨343, "DU/2022/1124"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_1241
