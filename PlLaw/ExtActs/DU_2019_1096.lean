import PlLaw.Ext

/-! DU/2019/1096: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1096
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2011/696" => .obowiazujacy
  | "DU/2018/1515" => .obowiazujacy
  | "DU/2018/2429" => .obowiazujacy
  | "DU/2019/399" => .obowiazujacy
  | "DU/2019/784" => .uchylony
  | "DU/2019/959" => .obowiazujacy
  | "DU/2019/999" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/999"⟩, ⟨0, "DU/2011/696"⟩, ⟨23, "DU/2018/1515"⟩, ⟨23, "DU/2018/2429"⟩, ⟨23, "DU/2019/959"⟩, ⟨24, "DU/2019/399"⟩, ⟨24, "DU/2019/999"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/784"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1096
