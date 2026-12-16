import PlLaw.Ext

/-! DU/1996/703: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1996_703
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1996/703" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2017/1278" => .uchylony
  | "DU/2017/1523" => .uchylony
  | "DU/2017/1768" => .uchylony
  | "DU/2018/398" => .obowiazujacy
  | "DU/2018/650" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/398"⟩, ⟨0, "DU/2018/650"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1996/703"⟩, ⟨1, "DU/2018/398"⟩, ⟨1, "DU/2018/650"⟩, ⟨5, "DU/1964/93"⟩, ⟨44, "DU/2005/1538"⟩, ⟨107, "DU/2005/1538"⟩, ⟨116, "DU/2005/1538"⟩, ⟨132, "DU/1964/296"⟩, ⟨195, "DU/1964/296"⟩, ⟨199, "DU/1964/93"⟩, ⟨204, "DU/1964/296"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1523"⟩, ⟨0, "DU/2017/1278"⟩, ⟨44, "DU/2017/1768"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1996_703
