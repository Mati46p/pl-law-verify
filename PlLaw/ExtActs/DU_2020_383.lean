import PlLaw.Ext

/-! DU/2020/383: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_383
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1993/34" => .obowiazujacy
  | "DU/2005/728" => .obowiazujacy
  | "DU/2018/1717" => .obowiazujacy
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/1655" => .obowiazujacy
  | "DU/2019/1801" => .uchylony
  | "DU/2019/361" => .uchylony
  | "DU/2019/643" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/643"⟩, ⟨0, "DU/2019/1495"⟩, ⟨0, "DU/2019/1655"⟩, ⟨0, "DU/1993/34"⟩, ⟨1, "DU/2005/728"⟩, ⟨3, "DU/2019/643"⟩, ⟨3, "DU/2019/1495"⟩, ⟨3, "DU/2019/1655"⟩, ⟨3, "DU/1993/34"⟩, ⟨4, "DU/1993/34"⟩, ⟨6, "DU/2018/1717"⟩, ⟨6, "DU/1993/34"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/361"⟩, ⟨1, "DU/2019/1801"⟩, ⟨3, "DU/2019/361"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_383
