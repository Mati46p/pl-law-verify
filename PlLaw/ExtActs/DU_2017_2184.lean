import PlLaw.Ext

/-! DU/2017/2184: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_2184
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2000/718" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | "DU/2014/1146" => .obowiazujacy
  | "DU/2017/2184" => .obowiazujacy
  | "DU/2017/2203" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2017/60" => .obowiazujacy
  | "DU/2017/949" => .obowiazujacy
  | "DU/2018/2245" => .obowiazujacy
  | "DU/2019/1287" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/818" => .obowiazujacy
  | "DU/2022/1116" => .obowiazujacy
  | "DU/2022/2454" => .uchylony
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/1562" => .obowiazujacy
  | "DU/2024/1635" => .obowiazujacy
  | "DU/2024/604" => .uchylony
  | "DU/2024/737" => .uchylony
  | "DU/2024/834" => .obowiazujacy
  | "DU/2024/854" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2024/1222"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2017/2184"⟩, ⟨1, "DU/2024/1222"⟩, ⟨4, "DU/2024/854"⟩, ⟨4, "DU/2024/1562"⟩, ⟨4, "DU/2024/1635"⟩, ⟨4, "DU/2017/59"⟩, ⟨7, "DU/2017/59"⟩, ⟨40, "DU/2024/834"⟩, ⟨40, "DU/2024/1222"⟩, ⟨40, "DU/2010/675"⟩, ⟨47, "DU/2020/818"⟩, ⟨47, "DU/2014/1146"⟩, ⟨58, "DU/2010/675"⟩, ⟨74, "DU/2024/1221"⟩, ⟨118, "DU/2017/60"⟩, ⟨118, "DU/2017/949"⟩, ⟨118, "DU/2017/2203"⟩, ⟨118, "DU/2018/2245"⟩, ⟨118, "DU/2019/1287"⟩, ⟨118, "DU/2022/1116"⟩, ⟨118, "DU/2017/59"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/2454"⟩, ⟨4, "DU/2024/737"⟩, ⟨40, "DU/2024/604"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_2184
