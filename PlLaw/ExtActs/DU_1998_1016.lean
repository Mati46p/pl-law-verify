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
def okRefs : List ExtRef := [⟨6, "DU/1991/149"⟩, ⟨115, "DU/1971/114"⟩, ⟨115, "DU/2001/1148"⟩, ⟨222, "DU/2010/1228"⟩, ⟨268, "DU/2006/1592"⟩, ⟨270, "DU/1991/149"⟩, ⟨330, "DU/2002/1270"⟩, ⟨359, "DU/2012/1529"⟩, ⟨381, "DU/1984/24"⟩, ⟨400, "DU/2006/1592"⟩, ⟨406, "DU/2002/1270"⟩, ⟨422, "DU/2002/676"⟩, ⟨426, "DU/2002/676"⟩, ⟨430, "DU/1960/168"⟩, ⟨445, "DU/1991/149"⟩, ⟨458, "DU/2016/177"⟩, ⟨465, "DU/2016/177"⟩, ⟨482, "DU/2006/1592"⟩, ⟨509, "DU/2006/1592"⟩, ⟨511, "DU/2007/561"⟩, ⟨520, "DU/2006/1592"⟩, ⟨553, "DU/1997/741"⟩, ⟨554, "DU/1997/741"⟩, ⟨561, "DU/1959/62"⟩, ⟨624, "DU/2018/2529"⟩, ⟨628, "DU/1991/75"⟩, ⟨634, "DU/1964/93"⟩, ⟨641, "DU/1991/493"⟩, ⟨642, "DU/1997/24"⟩, ⟨646, "DU/1991/493"⟩, ⟨672, "DU/1982/214"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨20, "DU/1969/94"⟩, ⟨671, "DU/1985/170"⟩, ⟨674, "DU/1984/98"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1998_1016
