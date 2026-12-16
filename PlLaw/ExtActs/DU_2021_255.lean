import PlLaw.Ext

/-! DU/2021/255: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_255
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/43" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/558" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2007/343" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2010/1496" => .uchylony
  | "DU/2013/21" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2019/1214" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2024/1907" => .obowiazujacy
  | "DU/2026/203" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2007/590"⟩, ⟨3, "DU/2002/558"⟩, ⟨6, "DU/2007/590"⟩, ⟨9, "DU/2009/1240"⟩, ⟨10, "DU/1964/93"⟩, ⟨11, "DU/2015/978"⟩, ⟨12, "DU/2003/535"⟩, ⟨13, "DU/2007/343"⟩, ⟨14, "DU/2007/590"⟩, ⟨17, "DU/2001/1381"⟩, ⟨17, "DU/2019/1214"⟩, ⟨20, "DU/1960/168"⟩, ⟨116, "DU/2001/1381"⟩, ⟨118, "DU/2002/1204"⟩, ⟨125, "DU/2019/1214"⟩, ⟨214, "DU/1997/43"⟩, ⟨236, "DU/2000/1099"⟩, ⟨236, "DU/1964/93"⟩, ⟨268, "DU/2022/655"⟩, ⟨270, "DU/2022/655"⟩, ⟨323, "DU/2013/21"⟩, ⟨336, "DU/2016/2259"⟩, ⟨363, "DU/2006/1592"⟩, ⟨387, "DU/1964/93"⟩, ⟨407, "DU/1964/93"⟩, ⟨414, "DU/1997/679"⟩, ⟨418, "DU/1997/679"⟩, ⟨431, "DU/2022/655"⟩, ⟨533, "DU/2010/1228"⟩, ⟨557, "DU/2008/1570"⟩, ⟨576, "DU/1997/679"⟩, ⟨577, "DU/1997/679"⟩, ⟨581, "DU/2024/1907"⟩, ⟨581, "DU/1997/943"⟩, ⟨584, "DU/2026/203"⟩, ⟨586, "DU/1997/348"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨578, "DU/2010/1496"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_255
