import PlLaw.Ext

/-! DU/2023/852: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_852
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/689" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2013/403" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2021/1805" => .uchylony
  | "DU/2021/2095" => .uchylony
  | "DU/2021/2262" => .obowiazujacy
  | "DU/2021/2268" => .uchylony
  | "DU/2021/255" => .obowiazujacy
  | "DU/2021/275" => .uchylony
  | "DU/2022/1009" => .uchylony
  | "DU/2022/1138" => .uchylony
  | "DU/2022/2581" => .obowiazujacy
  | "DU/2022/2640" => .obowiazujacy
  | "DU/2022/479" => .uchylony
  | "DU/2022/988" => .uchylony
  | "DU/2023/10" => .uchylony
  | "DU/2023/100" => .uchylony
  | "DU/2023/240" => .obowiazujacy
  | "DU/2023/294" => .uchylony
  | "DU/2023/351" => .uchylony
  | "DU/2023/390" => .uchylony
  | "DU/2023/658" => .obowiazujacy
  | "DU/2023/711" => .uchylony
  | "DU/2023/775" => .uchylony
  | "DU/2023/803" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2022/2581"⟩, ⟨0, "DU/2022/2640"⟩, ⟨0, "DU/2007/331"⟩, ⟨92, "DU/1964/296"⟩, ⟨98, "DU/1966/151"⟩, ⟨111, "DU/1997/553"⟩, ⟨112, "DU/2023/173"⟩, ⟨112, "DU/2023/240"⟩, ⟨112, "DU/1997/776"⟩, ⟨113, "DU/1998/887"⟩, ⟨114, "DU/1999/689"⟩, ⟨115, "DU/2023/658"⟩, ⟨115, "DU/2003/2255"⟩, ⟨120, "DU/2013/403"⟩, ⟨121, "DU/2020/374"⟩, ⟨122, "DU/2021/2262"⟩, ⟨136, "DU/2021/255"⟩, ⟨138, "DU/2023/803"⟩, ⟨138, "DU/1960/168"⟩, ⟨139, "DU/2021/255"⟩, ⟨145, "DU/1997/602"⟩, ⟨146, "DU/1997/602"⟩, ⟨148, "DU/2004/593"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/275"⟩, ⟨92, "DU/2021/1805"⟩, ⟨98, "DU/2022/479"⟩, ⟨111, "DU/2022/1138"⟩, ⟨112, "DU/2023/100"⟩, ⟨113, "DU/2022/1009"⟩, ⟨114, "DU/2023/10"⟩, ⟨115, "DU/2023/390"⟩, ⟨120, "DU/2023/711"⟩, ⟨121, "DU/2021/2095"⟩, ⟨122, "DU/2023/351"⟩, ⟨136, "DU/2023/294"⟩, ⟨138, "DU/2023/775"⟩, ⟨145, "DU/2022/988"⟩, ⟨148, "DU/2021/2268"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_852
