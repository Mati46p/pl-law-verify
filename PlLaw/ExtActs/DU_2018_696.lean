import PlLaw.Ext

/-! DU/2018/696: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_696
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2014/1741" => .obowiazujacy
  | "DU/2014/183" => .obowiazujacy
  | "DU/2015/1311" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/2064" => .uchylony
  | "DU/2017/1524" => .obowiazujacy
  | "DU/2017/657" => .uchylony
  | "DU/2018/138" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2017/2286"⟩, ⟨0, "DU/2018/138"⟩, ⟨0, "DU/2010/1427"⟩, ⟨5, "DU/2014/183"⟩, ⟨5, "DU/2015/1311"⟩, ⟨5, "DU/2016/1579"⟩, ⟨6, "DU/2017/1524"⟩, ⟨6, "DU/2014/1741"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/657"⟩, ⟨6, "DU/2016/2064"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_696
