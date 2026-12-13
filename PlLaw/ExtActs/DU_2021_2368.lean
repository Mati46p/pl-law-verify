import PlLaw.Ext

/-! DU/2021/2368: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_2368
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/943" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2019/1924" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/1262" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2021/1853" => .uchylony
  | "DU/2021/1893" => .uchylony
  | "DU/2021/2095" => .uchylony
  | "DU/2021/2120" => .obowiazujacy
  | "DU/2021/2133" => .obowiazujacy
  | "DU/2021/2233" => .uchylony
  | "DU/2021/2262" => .obowiazujacy
  | "DU/2021/2269" => .obowiazujacy
  | "DU/2021/2317" => .obowiazujacy
  | "DU/2021/839" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2021/2120"⟩, ⟨0, "DU/2021/2133"⟩, ⟨0, "DU/2021/2262"⟩, ⟨0, "DU/2021/2269"⟩, ⟨0, "DU/2021/2317"⟩, ⟨0, "DU/2020/374"⟩, ⟨6, "DU/1997/943"⟩, ⟨9, "DU/2017/1566"⟩, ⟨21, "DU/2019/1924"⟩, ⟨22, "DU/2020/568"⟩, ⟨25, "DU/2020/1262"⟩, ⟨27, "DU/2019/2019"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/2095"⟩, ⟨6, "DU/2021/1893"⟩, ⟨9, "DU/2021/2233"⟩, ⟨21, "DU/2021/1853"⟩, ⟨25, "DU/2021/839"⟩, ⟨27, "DU/2004/177"⟩, ⟨28, "DU/2004/177"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_2368
