import PlLaw.Ext

/-! DU/2019/823: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_823
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/484" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2019/823" => .obowiazujacy
  | "DU/2020/224" => .uchylony
  | "DU/2022/1409" => .uchylony
  | "DU/2023/1270" => .uchylony
  | "DU/2023/742" => .uchylony
  | "DU/2024/1089" => .obowiazujacy
  | "DU/2024/1320" => .uchylony
  | "DU/2024/291" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2024/1089"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2019/823"⟩, ⟨1, "DU/2024/1089"⟩, ⟨2, "DU/2018/1668"⟩, ⟨18, "DU/2024/291"⟩, ⟨18, "DU/1997/484"⟩, ⟨20, "DU/1997/484"⟩, ⟨22, "DU/2009/1240"⟩, ⟨42, "DU/2018/1668"⟩, ⟨64, "DU/2019/2019"⟩, ⟨100, "DU/2011/1092"⟩, ⟨101, "DU/2018/1668"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/1409"⟩, ⟨2, "DU/2023/742"⟩, ⟨22, "DU/2023/1270"⟩, ⟨64, "DU/2024/1320"⟩, ⟨100, "DU/2020/224"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_823
