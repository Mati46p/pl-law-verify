import PlLaw.Ext

/-! DU/2022/1115: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1115
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2020/105" => .uchylony
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/723" => .uchylony
  | "DU/2021/1064" => .uchylony
  | "DU/2021/1728" => .obowiazujacy
  | "DU/2021/1882" => .uchylony
  | "DU/2021/1940" => .uchylony
  | "DU/2021/2333" => .obowiazujacy
  | "DU/2021/2447" => .obowiazujacy
  | "DU/2021/2448" => .obowiazujacy
  | "DU/2021/2490" => .obowiazujacy
  | "DU/2021/575" => .uchylony
  | "DU/2022/1009" => .uchylony
  | "DU/2022/1061" => .uchylony
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2022/504" => .uchylony
  | "DU/2022/520" => .uchylony
  | "DU/2022/655" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2022/655"⟩, ⟨0, "DU/1994/36"⟩, ⟨4, "DU/2020/2320"⟩, ⟨4, "DU/2021/2333"⟩, ⟨4, "DU/2021/2448"⟩, ⟨4, "DU/2021/2490"⟩, ⟨4, "DU/1994/214"⟩, ⟨19, "DU/2021/2333"⟩, ⟨19, "DU/2021/2447"⟩, ⟨19, "DU/2021/2448"⟩, ⟨19, "DU/2022/655"⟩, ⟨19, "DU/1990/179"⟩, ⟨20, "DU/1990/462"⟩, ⟨21, "DU/2021/2490"⟩, ⟨21, "DU/1991/400"⟩, ⟨22, "DU/1997/934"⟩, ⟨23, "DU/2022/1079"⟩, ⟨23, "DU/1998/887"⟩, ⟨24, "DU/2021/1728"⟩, ⟨24, "DU/2021/2448"⟩, ⟨24, "DU/2022/655"⟩, ⟨24, "DU/2010/523"⟩, ⟨25, "DU/2021/1728"⟩, ⟨25, "DU/2021/2333"⟩, ⟨25, "DU/2022/655"⟩, ⟨25, "DU/2018/138"⟩, ⟨27, "DU/1998/1118"⟩, ⟨32, "DU/1998/1118"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/520"⟩, ⟨4, "DU/2020/723"⟩, ⟨19, "DU/2021/1882"⟩, ⟨20, "DU/2022/1061"⟩, ⟨21, "DU/2021/1940"⟩, ⟨22, "DU/2020/105"⟩, ⟨23, "DU/2022/1009"⟩, ⟨24, "DU/2021/1064"⟩, ⟨25, "DU/2021/575"⟩, ⟨27, "DU/2022/504"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1115
