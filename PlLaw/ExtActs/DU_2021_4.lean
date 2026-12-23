import PlLaw.Ext

/-! DU/2021/4: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_4
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/19" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2017/2184" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/2245" => .obowiazujacy
  | "DU/2018/2432" => .obowiazujacy
  | "DU/2019/1287" => .obowiazujacy
  | "DU/2019/1942" => .uchylony
  | "DU/2019/2215" => .uchylony
  | "DU/2019/2248" => .obowiazujacy
  | "DU/2019/534" => .obowiazujacy
  | "DU/2020/1327" => .uchylony
  | "DU/2020/1334" => .uchylony
  | "DU/2020/1378" => .obowiazujacy
  | "DU/2020/695" => .obowiazujacy
  | "DU/2020/910" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1982/19"⟩, ⟨11, "DU/1991/425"⟩, ⟨26, "DU/2020/695"⟩, ⟨26, "DU/2011/814"⟩, ⟨27, "DU/2020/1378"⟩, ⟨27, "DU/2017/59"⟩, ⟨34, "DU/2017/2184"⟩, ⟨38, "DU/2018/2245"⟩, ⟨38, "DU/2018/2432"⟩, ⟨38, "DU/2019/534"⟩, ⟨38, "DU/2019/1287"⟩, ⟨38, "DU/2019/2248"⟩, ⟨42, "DU/2018/2245"⟩, ⟨42, "DU/2018/2432"⟩, ⟨42, "DU/2019/534"⟩, ⟨42, "DU/2019/1287"⟩, ⟨42, "DU/2019/2248"⟩, ⟨43, "DU/2020/1378"⟩, ⟨43, "DU/2017/59"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/2215"⟩, ⟨11, "DU/2020/1327"⟩, ⟨26, "DU/2019/1942"⟩, ⟨27, "DU/2020/910"⟩, ⟨34, "DU/2020/1334"⟩, ⟨43, "DU/2020/910"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_4
