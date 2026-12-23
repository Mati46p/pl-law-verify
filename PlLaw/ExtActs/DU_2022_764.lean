import PlLaw.Ext

/-! DU/2022/764: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_764
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2017/623" => .obowiazujacy
  | "DU/2020/2050" => .uchylony
  | "DU/2020/481" => .uchylony
  | "DU/2021/1923" => .uchylony
  | "DU/2021/2469" => .obowiazujacy
  | "DU/2022/24" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2022/91" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2021/2469"⟩, ⟨0, "DU/2022/763"⟩, ⟨0, "DU/2005/1485"⟩, ⟨22, "DU/2022/91"⟩, ⟨22, "DU/2022/655"⟩, ⟨22, "DU/2006/1635"⟩, ⟨25, "DU/2022/24"⟩, ⟨25, "DU/2017/623"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/2050"⟩, ⟨22, "DU/2021/1923"⟩, ⟨25, "DU/2020/481"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_764
