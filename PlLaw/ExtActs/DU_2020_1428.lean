import PlLaw.Ext

/-! DU/2020/1428: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_1428
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/149" => .obowiazujacy
  | "DU/1991/75" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/1428" => .obowiazujacy
  | "DU/2021/1693" => .uchylony
  | "DU/2021/1858" => .uchylony
  | "DU/2021/794" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2020/1428"⟩, ⟨0, "DU/2021/794"⟩, ⟨0, "DU/2000/718"⟩, ⟨2, "DU/2020/1428"⟩, ⟨3, "DU/2021/794"⟩, ⟨6, "DU/1991/75"⟩, ⟨7, "DU/1991/75"⟩, ⟨8, "DU/1991/75"⟩, ⟨11, "DU/1991/149"⟩, ⟨19, "DU/1991/149"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨6, "DU/2021/1858"⟩, ⟨11, "DU/2021/1693"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_1428
