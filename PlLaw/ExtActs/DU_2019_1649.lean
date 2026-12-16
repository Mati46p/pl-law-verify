import PlLaw.Ext

/-! DU/2019/1649: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1649
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2013/403" => .obowiazujacy
  | "DU/2016/1020" => .obowiazujacy
  | "DU/2017/67" => .uchylony
  | "DU/2018/647" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/296"⟩, ⟨7, "DU/1991/350"⟩, ⟨11, "DU/1992/86"⟩, ⟨15, "DU/1993/211"⟩, ⟨18, "DU/1997/926"⟩, ⟨20, "DU/2013/403"⟩, ⟨22, "DU/1997/939"⟩, ⟨22, "DU/2013/403"⟩, ⟨23, "DU/1998/930"⟩, ⟨30, "DU/2009/1240"⟩, ⟨33, "DU/2012/855"⟩, ⟨34, "DU/2013/403"⟩, ⟨67, "DU/2016/1020"⟩, ⟨71, "DU/2018/647"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨70, "DU/2017/67"⟩, ⟨92, "DU/2004/177"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1649
