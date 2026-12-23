import PlLaw.Ext

/-! DU/2022/1783: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1783
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/60" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/2003/721" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2021/2095" => .uchylony
  | "DU/2021/2351" => .uchylony
  | "DU/2022/1002" => .obowiazujacy
  | "DU/2022/1029" => .uchylony
  | "DU/2022/1260" => .obowiazujacy
  | "DU/2022/1261" => .obowiazujacy
  | "DU/2022/1557" => .obowiazujacy
  | "DU/2022/1693" => .uchylony
  | "DU/2022/176" => .uchylony
  | "DU/2022/1768" => .obowiazujacy
  | "DU/2022/88" => .obowiazujacy
  | "DU/2022/988" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2022/1768"⟩, ⟨0, "DU/1985/60"⟩, ⟨31, "DU/2022/88"⟩, ⟨31, "DU/2022/1557"⟩, ⟨31, "DU/2022/1768"⟩, ⟨31, "DU/1994/414"⟩, ⟨41, "DU/2022/1002"⟩, ⟨41, "DU/2022/1768"⟩, ⟨41, "DU/1997/602"⟩, ⟨45, "DU/1985/60"⟩, ⟨46, "DU/2022/1768"⟩, ⟨46, "DU/2003/721"⟩, ⟨49, "DU/2022/1260"⟩, ⟨49, "DU/2022/1261"⟩, ⟨49, "DU/2008/1227"⟩, ⟨50, "DU/1985/60"⟩, ⟨51, "DU/1985/60"⟩, ⟨52, "DU/2020/374"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/1693"⟩, ⟨31, "DU/2021/2351"⟩, ⟨41, "DU/2022/988"⟩, ⟨46, "DU/2022/176"⟩, ⟨49, "DU/2022/1029"⟩, ⟨52, "DU/2021/2095"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1783
