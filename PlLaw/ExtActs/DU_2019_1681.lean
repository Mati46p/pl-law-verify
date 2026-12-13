import PlLaw.Ext

/-! DU/2019/1681: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1681
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2017/2203" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/2245" => .obowiazujacy
  | "DU/2019/1078" => .obowiazujacy
  | "DU/2019/1148" => .uchylony
  | "DU/2019/1287" => .obowiazujacy
  | "DU/2019/1680" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1078"⟩, ⟨0, "DU/2019/1287"⟩, ⟨0, "DU/2019/1680"⟩, ⟨0, "DU/2017/59"⟩, ⟨13, "DU/2017/2203"⟩, ⟨13, "DU/2018/2245"⟩, ⟨13, "DU/2019/1287"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/1148"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1681
