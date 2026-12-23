import PlLaw.Ext

/-! DU/2020/150: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_150
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1996/622" => .obowiazujacy
  | "DU/2009/666" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2015/1688" => .obowiazujacy
  | "DU/2019/1403" => .obowiazujacy
  | "DU/2019/1579" => .obowiazujacy
  | "DU/2019/1895" => .uchylony
  | "DU/2019/2010" => .uchylony
  | "DU/2019/2020" => .obowiazujacy
  | "DU/2019/521" => .uchylony
  | "DU/2019/701" => .uchylony
  | "DU/2019/730" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/730"⟩, ⟨0, "DU/2019/1403"⟩, ⟨0, "DU/2019/1579"⟩, ⟨0, "DU/2013/21"⟩, ⟨8, "DU/2019/2020"⟩, ⟨8, "DU/1996/622"⟩, ⟨15, "DU/2019/1403"⟩, ⟨15, "DU/2009/666"⟩, ⟨18, "DU/2015/1688"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/701"⟩, ⟨8, "DU/2019/2010"⟩, ⟨15, "DU/2019/521"⟩, ⟨18, "DU/2019/1895"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_150
