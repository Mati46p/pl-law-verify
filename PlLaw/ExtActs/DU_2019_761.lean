import PlLaw.Ext

/-! DU/2019/761: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_761
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/425" => .obowiazujacy
  | "DU/2017/2203" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2017/60" => .obowiazujacy
  | "DU/2017/949" => .obowiazujacy
  | "DU/2018/1457" => .uchylony
  | "DU/2018/1560" => .obowiazujacy
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/2245" => .obowiazujacy
  | "DU/2018/2432" => .obowiazujacy
  | "DU/2018/996" => .uchylony
  | "DU/2019/534" => .obowiazujacy
  | "DU/2019/730" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/1560"⟩, ⟨0, "DU/2018/1669"⟩, ⟨0, "DU/2018/2245"⟩, ⟨0, "DU/2019/730"⟩, ⟨0, "DU/1991/425"⟩, ⟨3, "DU/2017/59"⟩, ⟨4, "DU/2017/60"⟩, ⟨4, "DU/2017/949"⟩, ⟨4, "DU/2017/2203"⟩, ⟨4, "DU/2018/2245"⟩, ⟨4, "DU/2018/2432"⟩, ⟨4, "DU/2019/534"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/1457"⟩, ⟨3, "DU/2018/996"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_761
