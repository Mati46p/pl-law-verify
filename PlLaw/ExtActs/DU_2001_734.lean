import PlLaw.Ext

/-! DU/2001/734: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_734
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1984/268" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/734" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2018/1716" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/333" => .uchylony
  | "DU/2021/2021" => .uchylony
  | "DU/2022/1385" => .uchylony
  | "DU/2022/1504" => .obowiazujacy
  | "DU/2022/1561" => .obowiazujacy
  | "DU/2022/2456" => .obowiazujacy
  | "DU/2022/2461" => .obowiazujacy
  | "DU/2022/2540" => .uchylony
  | "DU/2022/2647" => .uchylony
  | "DU/2022/504" => .uchylony
  | "DU/2023/100" => .uchylony
  | "DU/2023/1059" => .obowiazujacy
  | "DU/2023/1114" => .obowiazujacy
  | "DU/2023/240" => .obowiazujacy
  | "DU/2023/390" => .uchylony
  | "DU/2023/658" => .obowiazujacy
  | "DU/2023/790" => .uchylony
  | "DU/2023/852" => .obowiazujacy
  | "DU/2023/904" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2001/734"⟩, ⟨1, "DU/2022/1561"⟩, ⟨2, "DU/2022/2456"⟩, ⟨4, "DU/2022/1561"⟩, ⟨5, "DU/2022/2456"⟩, ⟨30, "DU/2022/1504"⟩, ⟨30, "DU/2022/2461"⟩, ⟨30, "DU/1998/1118"⟩, ⟨31, "DU/2023/658"⟩, ⟨31, "DU/2023/852"⟩, ⟨31, "DU/2003/2255"⟩, ⟨33, "DU/1984/268"⟩, ⟨34, "DU/1991/350"⟩, ⟨35, "DU/2023/1059"⟩, ⟨35, "DU/1998/930"⟩, ⟨35, "DU/2003/2255"⟩, ⟨46, "DU/2023/173"⟩, ⟨46, "DU/2023/240"⟩, ⟨46, "DU/2023/852"⟩, ⟨46, "DU/1997/776"⟩, ⟨63, "DU/2023/1114"⟩, ⟨63, "DU/1995/654"⟩, ⟨72, "DU/2018/1716"⟩, ⟨79, "DU/1997/348"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/2021"⟩, ⟨30, "DU/2022/504"⟩, ⟨31, "DU/2023/390"⟩, ⟨33, "DU/2020/333"⟩, ⟨34, "DU/2022/2647"⟩, ⟨35, "DU/2022/2540"⟩, ⟨46, "DU/2023/100"⟩, ⟨63, "DU/2023/790"⟩, ⟨72, "DU/2023/904"⟩, ⟨79, "DU/2022/1385"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_734
