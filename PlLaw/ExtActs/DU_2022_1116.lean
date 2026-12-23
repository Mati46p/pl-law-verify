import PlLaw.Ext

/-! DU/2022/1116: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1116
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/19" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2004/1001" => .uchylony
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2017/2203" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2017/60" => .obowiazujacy
  | "DU/2018/2245" => .obowiazujacy
  | "DU/2023/2005" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/425"⟩, ⟨39, "DU/1982/19"⟩, ⟨45, "DU/2011/814"⟩, ⟨49, "DU/2017/59"⟩, ⟨85, "DU/2017/60"⟩, ⟨91, "DU/2017/2203"⟩, ⟨94, "DU/2018/2245"⟩, ⟨102, "DU/2023/2005"⟩, ⟨109, "DU/2023/2005"⟩, ⟨170, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨42, "DU/2003/1966"⟩, ⟨195, "DU/2004/1001"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1116
