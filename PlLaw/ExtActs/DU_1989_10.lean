import PlLaw.Ext

/-! DU/1989/10: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1989_10
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1981/122" => .obowiazujacy
  | "DU/1985/99" => .uchylony
  | "DU/1989/10" => .obowiazujacy
  | "DU/1991/127" => .uchylony
  | "DU/2000/718" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/1998" => .uchylony
  | "DU/2021/1317" => .uchylony
  | "DU/2022/655" => .obowiazujacy
  | "DU/2022/974" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2022/655"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1989/10"⟩, ⟨1, "DU/2022/655"⟩, ⟨3, "DU/1981/122"⟩, ⟨24, "DU/1981/122"⟩, ⟨47, "DU/2022/655"⟩, ⟨47, "DU/2022/974"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/1998"⟩, ⟨3, "DU/2021/1317"⟩, ⟨20, "DU/1991/127"⟩, ⟨20, "DU/1985/99"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1989_10
