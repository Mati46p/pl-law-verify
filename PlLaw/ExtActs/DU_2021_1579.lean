import PlLaw.Ext

/-! DU/2021/1579: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_1579
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/217" => .obowiazujacy
  | "DU/1989/106" => .obowiazujacy
  | "DU/1991/235" => .obowiazujacy
  | "DU/1996/3" => .obowiazujacy
  | "DU/2018/1027" => .uchylony
  | "DU/2019/1809" => .uchylony
  | "DU/2019/210" => .uchylony
  | "DU/2019/491" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1996/3"⟩, ⟨7, "DU/1982/217"⟩, ⟨8, "DU/1989/106"⟩, ⟨9, "DU/1991/235"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/1027"⟩, ⟨7, "DU/2019/491"⟩, ⟨8, "DU/2019/210"⟩, ⟨9, "DU/2019/1809"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_1579
