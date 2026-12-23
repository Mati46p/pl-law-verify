import PlLaw.Ext

/-! DU/2019/1667: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1667
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2017/67" => .uchylony
  | "DU/2018/2187" => .uchylony
  | "DU/2019/1571" => .obowiazujacy
  | "DU/2019/1649" => .obowiazujacy
  | "DU/2019/369" => .uchylony
  | "DU/2019/517" => .uchylony
  | "DU/2019/900" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1571"⟩, ⟨0, "DU/2007/331"⟩, ⟨18, "DU/1997/926"⟩, ⟨19, "DU/1997/939"⟩, ⟨20, "DU/2019/1649"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/369"⟩, ⟨18, "DU/2019/900"⟩, ⟨19, "DU/2018/2187"⟩, ⟨20, "DU/2019/517"⟩, ⟨20, "DU/2017/67"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1667
