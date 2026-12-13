import PlLaw.Ext

/-! DU/2022/1723: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1723
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/2007/343" => .obowiazujacy
  | "DU/2018/2538" => .obowiazujacy
  | "DU/2019/1524" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2021/1093" => .obowiazujacy
  | "DU/2021/2095" => .uchylony
  | "DU/2022/1385" => .uchylony
  | "DU/2022/1477" => .obowiazujacy
  | "DU/2022/1537" => .uchylony
  | "DU/2022/1613" => .uchylony
  | "DU/2022/1692" => .obowiazujacy
  | "DU/2022/202" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/348"⟩, ⟨12, "DU/2018/2538"⟩, ⟨14, "DU/2007/343"⟩, ⟨39, "DU/2019/1524"⟩, ⟨39, "DU/2021/1093"⟩, ⟨40, "DU/2020/374"⟩, ⟨41, "DU/2022/202"⟩, ⟨41, "DU/2022/1477"⟩, ⟨41, "DU/2022/1692"⟩, ⟨68, "DU/1997/484"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/1385"⟩, ⟨14, "DU/2022/1537"⟩, ⟨40, "DU/2021/2095"⟩, ⟨68, "DU/2022/1613"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1723
