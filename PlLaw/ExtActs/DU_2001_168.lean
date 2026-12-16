import PlLaw.Ext

/-! DU/2001/168: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_168
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/493" => .obowiazujacy
  | "DU/1994/83" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/168" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/115" => .uchylony
  | "DU/2020/194" => .uchylony
  | "DU/2021/1062" => .uchylony
  | "DU/2021/464" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2021/464"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2001/168"⟩, ⟨1, "DU/2021/464"⟩, ⟨21, "DU/1991/493"⟩, ⟨37, "DU/2021/464"⟩, ⟨37, "DU/2021/1003"⟩, ⟨67, "DU/1994/83"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/115"⟩, ⟨21, "DU/2020/194"⟩, ⟨67, "DU/2021/1062"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_168
