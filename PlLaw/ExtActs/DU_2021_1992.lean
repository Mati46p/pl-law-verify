import PlLaw.Ext

/-! DU/2021/1992: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_1992
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/461" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2003/721" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2021/1992" => .obowiazujacy
  | "DU/2022/1710" => .uchylony
  | "DU/2022/1812" => .obowiazujacy
  | "DU/2022/1933" => .obowiazujacy
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2022/295" => .uchylony
  | "DU/2023/1088" => .obowiazujacy
  | "DU/2023/1113" => .obowiazujacy
  | "DU/2023/1114" => .obowiazujacy
  | "DU/2023/1270" => .uchylony
  | "DU/2023/1273" => .obowiazujacy
  | "DU/2023/162" => .uchylony
  | "DU/2023/185" => .obowiazujacy
  | "DU/2023/344" => .uchylony
  | "DU/2023/412" => .obowiazujacy
  | "DU/2023/553" => .obowiazujacy
  | "DU/2023/682" => .uchylony
  | "DU/2023/825" => .obowiazujacy
  | "DU/2023/967" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2021/1992"⟩, ⟨0, "DU/2000/718"⟩, ⟨1, "DU/2023/185"⟩, ⟨2, "DU/2023/1088"⟩, ⟨4, "DU/2023/185"⟩, ⟨5, "DU/2023/1088"⟩, ⟨8, "DU/2023/1114"⟩, ⟨8, "DU/1990/461"⟩, ⟨9, "DU/2023/553"⟩, ⟨9, "DU/2023/967"⟩, ⟨9, "DU/1994/414"⟩, ⟨11, "DU/1994/414"⟩, ⟨12, "DU/2023/1113"⟩, ⟨12, "DU/1997/741"⟩, ⟨57, "DU/2022/1812"⟩, ⟨57, "DU/2022/1933"⟩, ⟨57, "DU/2022/2185"⟩, ⟨57, "DU/2023/412"⟩, ⟨57, "DU/2023/825"⟩, ⟨57, "DU/2019/2019"⟩, ⟨58, "DU/2023/1273"⟩, ⟨58, "DU/2009/1240"⟩, ⟨58, "DU/2019/2019"⟩, ⟨69, "DU/1997/741"⟩, ⟨72, "DU/1990/461"⟩, ⟨79, "DU/2009/1240"⟩, ⟨82, "DU/2003/721"⟩, ⟨85, "DU/2003/721"⟩, ⟨86, "DU/2003/721"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨8, "DU/2022/295"⟩, ⟨9, "DU/2023/682"⟩, ⟨12, "DU/2023/344"⟩, ⟨57, "DU/2022/1710"⟩, ⟨58, "DU/2023/1270"⟩, ⟨82, "DU/2023/162"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_1992
