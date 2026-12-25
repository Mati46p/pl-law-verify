import PlLaw.Ext

/-! DU/1998/1016: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1998_1016
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1959/62" => .obowiazujacy
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1969/94" => .uchylony
  | "DU/1971/114" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1984/24" => .obowiazujacy
  | "DU/1984/98" => .uchylony
  | "DU/1985/170" => .uchylony
  | "DU/1991/149" => .obowiazujacy
  | "DU/1991/493" => .obowiazujacy
  | "DU/1991/75" => .obowiazujacy
  | "DU/1997/24" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2016/177" => .obowiazujacy
  | "DU/2018/2529" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/1991/149"⟩, ⟨116, "DU/1971/114"⟩, ⟨116, "DU/2001/1148"⟩, ⟨223, "DU/2010/1228"⟩, ⟨269, "DU/2006/1592"⟩, ⟨271, "DU/1991/149"⟩, ⟨331, "DU/2002/1270"⟩, ⟨360, "DU/2012/1529"⟩, ⟨382, "DU/1984/24"⟩, ⟨401, "DU/2006/1592"⟩, ⟨407, "DU/2002/1270"⟩, ⟨423, "DU/2002/676"⟩, ⟨427, "DU/2002/676"⟩, ⟨431, "DU/1960/168"⟩, ⟨446, "DU/1991/149"⟩, ⟨459, "DU/2016/177"⟩, ⟨466, "DU/2016/177"⟩, ⟨483, "DU/2006/1592"⟩, ⟨510, "DU/2006/1592"⟩, ⟨512, "DU/2007/561"⟩, ⟨521, "DU/2006/1592"⟩, ⟨554, "DU/1997/741"⟩, ⟨555, "DU/1997/741"⟩, ⟨562, "DU/1959/62"⟩, ⟨625, "DU/2018/2529"⟩, ⟨629, "DU/1991/75"⟩, ⟨635, "DU/1964/93"⟩, ⟨642, "DU/1991/493"⟩, ⟨643, "DU/1997/24"⟩, ⟨647, "DU/1991/493"⟩, ⟨673, "DU/1982/214"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨21, "DU/1969/94"⟩, ⟨672, "DU/1985/170"⟩, ⟨675, "DU/1984/98"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1998_1016
