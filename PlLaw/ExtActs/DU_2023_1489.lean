import PlLaw.Ext

/-! DU/2023/1489: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1489
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/461" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2008/1055" => .obowiazujacy
  | "DU/2009/700" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2016/904" => .obowiazujacy
  | "DU/2018/1590" => .obowiazujacy
  | "DU/2021/922" => .obowiazujacy
  | "DU/2022/1235" => .uchylony
  | "DU/2022/1715" => .obowiazujacy
  | "DU/2022/1846" => .obowiazujacy
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2022/2632" => .uchylony
  | "DU/2022/2642" => .obowiazujacy
  | "DU/2022/295" => .uchylony
  | "DU/2023/1053" => .obowiazujacy
  | "DU/2023/1080" => .uchylony
  | "DU/2023/1088" => .obowiazujacy
  | "DU/2023/1114" => .obowiazujacy
  | "DU/2023/1433" => .uchylony
  | "DU/2023/202" => .uchylony
  | "DU/2023/547" => .obowiazujacy
  | "DU/2023/924" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2008/1055"⟩, ⟨4, "DU/2023/1114"⟩, ⟨4, "DU/1990/461"⟩, ⟨11, "DU/2023/1088"⟩, ⟨11, "DU/1990/462"⟩, ⟨17, "DU/2022/1715"⟩, ⟨17, "DU/2022/1846"⟩, ⟨17, "DU/2022/2185"⟩, ⟨17, "DU/2022/2642"⟩, ⟨17, "DU/2002/1112"⟩, ⟨18, "DU/2009/700"⟩, ⟨21, "DU/2023/547"⟩, ⟨21, "DU/2023/1053"⟩, ⟨21, "DU/2023/1088"⟩, ⟨21, "DU/2013/628"⟩, ⟨22, "DU/2016/904"⟩, ⟨23, "DU/2018/1590"⟩, ⟨23, "DU/2021/922"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/1433"⟩, ⟨4, "DU/2022/295"⟩, ⟨11, "DU/2023/1080"⟩, ⟨17, "DU/2022/1235"⟩, ⟨18, "DU/2023/924"⟩, ⟨21, "DU/2023/202"⟩, ⟨22, "DU/2022/2632"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1489
