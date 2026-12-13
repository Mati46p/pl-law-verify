import PlLaw.Ext

/-! DU/2017/202: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_202
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2010/618" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2016/1131" => .uchylony
  | "DU/2016/1311" => .obowiazujacy
  | "DU/2016/1991" => .obowiazujacy
  | "DU/2016/2260" => .obowiazujacy
  | "DU/2016/371" => .uchylony
  | "DU/2017/60" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/1079"⟩, ⟨0, "DU/2016/1311"⟩, ⟨0, "DU/2016/2260"⟩, ⟨0, "DU/2010/618"⟩, ⟨35, "DU/2016/1991"⟩, ⟨35, "DU/2017/60"⟩, ⟨35, "DU/2011/981"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/371"⟩, ⟨35, "DU/2016/1131"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_202
