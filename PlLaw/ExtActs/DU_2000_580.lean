import PlLaw.Ext

/-! DU/2000/580: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_580
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/580" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2002/1661" => .obowiazujacy
  | "DU/2016/862" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2022/1700" => .obowiazujacy
  | "DU/2022/2230" => .uchylony
  | "DU/2023/1068" => .uchylony
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/1705" => .obowiazujacy
  | "DU/2023/1860" => .obowiazujacy
  | "DU/2023/2005" => .obowiazujacy
  | "DU/2023/289" => .obowiazujacy
  | "DU/2023/659" => .uchylony
  | "DU/2023/685" => .uchylony
  | "DU/2023/825" => .obowiazujacy
  | "DU/2024/18" => .obowiazujacy
  | "DU/2024/96" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/1705"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2000/580"⟩, ⟨1, "DU/2023/1705"⟩, ⟨11, "DU/2022/1700"⟩, ⟨11, "DU/2023/289"⟩, ⟨11, "DU/2023/1860"⟩, ⟨16, "DU/2002/1661"⟩, ⟨43, "DU/2016/862"⟩, ⟨91, "DU/1960/168"⟩, ⟨120, "DU/2016/862"⟩, ⟨121, "DU/2016/862"⟩, ⟨156, "DU/1999/930"⟩, ⟨156, "DU/1971/114"⟩, ⟨163, "DU/2022/1700"⟩, ⟨165, "DU/2022/1700"⟩, ⟨185, "DU/2016/862"⟩, ⟨186, "DU/2016/862"⟩, ⟨187, "DU/2016/862"⟩, ⟨189, "DU/2002/1661"⟩, ⟨205, "DU/1999/930"⟩, ⟨205, "DU/1971/114"⟩, ⟨206, "DU/2022/1700"⟩, ⟨208, "DU/2002/1661"⟩, ⟨221, "DU/2022/1700"⟩, ⟨222, "DU/2022/1700"⟩, ⟨223, "DU/2022/1700"⟩, ⟨227, "DU/1999/930"⟩, ⟨228, "DU/1999/930"⟩, ⟨295, "DU/2023/825"⟩, ⟨295, "DU/2023/1705"⟩, ⟨295, "DU/1997/769"⟩, ⟨298, "DU/2024/18"⟩, ⟨298, "DU/2024/96"⟩, ⟨298, "DU/1997/769"⟩, ⟨298, "DU/1997/553"⟩, ⟨298, "DU/2000/1037"⟩, ⟨315, "DU/2000/1037"⟩, ⟨335, "DU/1960/168"⟩, ⟨338, "DU/2023/1234"⟩, ⟨338, "DU/2023/2005"⟩, ⟨338, "DU/1991/425"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/1068"⟩, ⟨16, "DU/2023/659"⟩, ⟨295, "DU/2023/685"⟩, ⟨338, "DU/2022/2230"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_580
