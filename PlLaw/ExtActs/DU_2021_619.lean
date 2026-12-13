import PlLaw.Ext

/-! DU/2021/619: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_619
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/425" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2017/2203" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2020/1327" => .uchylony
  | "DU/2020/1378" => .obowiazujacy
  | "DU/2020/2029" => .uchylony
  | "DU/2020/2400" => .uchylony
  | "DU/2020/910" => .uchylony
  | "DU/2021/4" => .obowiazujacy
  | "DU/2021/423" => .uchylony
  | "DU/2021/432" => .obowiazujacy
  | "DU/2021/478" => .uchylony
  | "DU/2021/584" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2020/1378"⟩, ⟨0, "DU/2021/4"⟩, ⟨0, "DU/2017/59"⟩, ⟨5, "DU/2021/432"⟩, ⟨5, "DU/1998/887"⟩, ⟨6, "DU/2011/814"⟩, ⟨16, "DU/2017/2203"⟩, ⟨17, "DU/2018/1668"⟩, ⟨23, "DU/2021/4"⟩, ⟨23, "DU/1991/425"⟩, ⟨26, "DU/2020/1378"⟩, ⟨26, "DU/2021/4"⟩, ⟨26, "DU/2017/59"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/910"⟩, ⟨5, "DU/2021/423"⟩, ⟨6, "DU/2021/584"⟩, ⟨16, "DU/2020/2029"⟩, ⟨16, "DU/2020/2400"⟩, ⟨17, "DU/2021/478"⟩, ⟨23, "DU/2020/1327"⟩, ⟨26, "DU/2020/910"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_619
