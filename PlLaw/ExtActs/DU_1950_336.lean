import PlLaw.Ext

/-! DU/1950/336: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1950_336
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1921/396" => .uchylony
  | "DU/1934/976" => .uchylony
  | "DU/1946/312" => .uchylony
  | "DU/1950/336" => .obowiazujacy
  | "DU/1960/168" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2021/1292" => .obowiazujacy
  | "DU/2021/1491" => .obowiazujacy
  | "DU/2021/1977" => .uchylony
  | "DU/2021/2052" => .obowiazujacy
  | "DU/2021/2120" => .obowiazujacy
  | "DU/2021/666" => .uchylony
  | "DU/2021/735" => .uchylony
  | "DU/2021/742" => .uchylony
  | "DU/2021/790" => .uchylony
  | "DU/2022/1095" => .obowiazujacy
  | "DU/2022/1301" => .obowiazujacy
  | "DU/2022/1344" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2022/830" => .obowiazujacy
  | "DU/2022/974" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2022/974"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1950/336"⟩, ⟨1, "DU/2022/974"⟩, ⟨13, "DU/2021/1292"⟩, ⟨13, "DU/2022/655"⟩, ⟨13, "DU/2022/830"⟩, ⟨13, "DU/2022/974"⟩, ⟨13, "DU/2011/657"⟩, ⟨48, "DU/2021/1491"⟩, ⟨48, "DU/2021/2052"⟩, ⟨48, "DU/2022/1301"⟩, ⟨48, "DU/1960/168"⟩, ⟨59, "DU/2021/2120"⟩, ⟨59, "DU/2022/830"⟩, ⟨59, "DU/2022/974"⟩, ⟨59, "DU/2022/1095"⟩, ⟨59, "DU/2022/1344"⟩, ⟨59, "DU/1997/152"⟩, ⟨59, "DU/2001/1381"⟩, ⟨74, "DU/2001/1381"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/742"⟩, ⟨13, "DU/2021/666"⟩, ⟨48, "DU/2021/735"⟩, ⟨59, "DU/2021/790"⟩, ⟨59, "DU/2021/1977"⟩, ⟨81, "DU/1921/396"⟩, ⟨81, "DU/1934/976"⟩, ⟨81, "DU/1946/312"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1950_336
