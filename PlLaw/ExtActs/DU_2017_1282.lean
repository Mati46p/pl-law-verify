import PlLaw.Ext

/-! DU/2017/1282: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_1282
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1984/268" => .obowiazujacy
  | "DU/1991/31" => .obowiazujacy
  | "DU/2002/1682" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/1923" => .obowiazujacy
  | "DU/2016/374" => .uchylony
  | "DU/2016/617" => .uchylony
  | "DU/2016/716" => .uchylony
  | "DU/2017/624" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/1579"⟩, ⟨0, "DU/2017/624"⟩, ⟨0, "DU/1984/268"⟩, ⟨3, "DU/2016/1579"⟩, ⟨3, "DU/2016/1923"⟩, ⟨3, "DU/2017/624"⟩, ⟨3, "DU/1991/31"⟩, ⟨6, "DU/2016/1579"⟩, ⟨6, "DU/2017/624"⟩, ⟨6, "DU/2002/1682"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/617"⟩, ⟨3, "DU/2016/716"⟩, ⟨6, "DU/2016/374"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_1282
