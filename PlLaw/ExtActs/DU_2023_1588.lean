import PlLaw.Ext

/-! DU/2023/1588: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1588
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1984/201" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2017/993" => .obowiazujacy
  | "DU/2018/1866" => .obowiazujacy
  | "DU/2018/2088" => .obowiazujacy
  | "DU/2019/103" => .obowiazujacy
  | "DU/2022/1097" => .uchylony
  | "DU/2022/2642" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2022/2642"⟩, ⟨0, "DU/2001/43"⟩, ⟨34, "DU/2017/993"⟩, ⟨35, "DU/1984/201"⟩, ⟨35, "DU/1984/202"⟩, ⟨35, "DU/1999/286"⟩, ⟨35, "DU/2018/1866"⟩, ⟨35, "DU/2018/2088"⟩, ⟨35, "DU/2019/103"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/1097"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1588
