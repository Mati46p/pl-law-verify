import PlLaw.Ext

/-! DU/2023/1606: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1606
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/59" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2005/1493" => .obowiazujacy
  | "DU/2016/862" => .obowiazujacy
  | "DU/2020/1359" => .uchylony
  | "DU/2021/1249" => .uchylony
  | "DU/2022/1375" => .uchylony
  | "DU/2022/2140" => .obowiazujacy
  | "DU/2022/2600" => .obowiazujacy
  | "DU/2022/2642" => .obowiazujacy
  | "DU/2023/1030" => .obowiazujacy
  | "DU/2023/127" => .uchylony
  | "DU/2023/1304" => .uchylony
  | "DU/2023/1429" => .obowiazujacy
  | "DU/2023/1550" => .uchylony
  | "DU/2023/217" => .uchylony
  | "DU/2023/289" => .obowiazujacy
  | "DU/2023/535" => .obowiazujacy
  | "DU/2023/614" => .obowiazujacy
  | "DU/2023/818" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2022/2140"⟩, ⟨0, "DU/1964/59"⟩, ⟨7, "DU/2023/1429"⟩, ⟨7, "DU/1964/296"⟩, ⟨17, "DU/1997/555"⟩, ⟨20, "DU/2022/2600"⟩, ⟨20, "DU/2023/818"⟩, ⟨20, "DU/1997/557"⟩, ⟨28, "DU/2022/2642"⟩, ⟨28, "DU/2023/289"⟩, ⟨28, "DU/2023/614"⟩, ⟨28, "DU/2023/1030"⟩, ⟨28, "DU/2023/1429"⟩, ⟨28, "DU/2001/1070"⟩, ⟨29, "DU/2023/289"⟩, ⟨29, "DU/2023/535"⟩, ⟨29, "DU/2005/1493"⟩, ⟨32, "DU/2016/862"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/1359"⟩, ⟨7, "DU/2023/1550"⟩, ⟨17, "DU/2022/1375"⟩, ⟨20, "DU/2023/127"⟩, ⟨28, "DU/2023/217"⟩, ⟨29, "DU/2021/1249"⟩, ⟨32, "DU/2023/1304"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1606
