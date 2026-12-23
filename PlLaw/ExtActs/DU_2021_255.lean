import PlLaw.Ext

/-! DU/2021/255: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_255
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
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
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2007/590"⟩, ⟨3, "DU/2002/558"⟩, ⟨6, "DU/2007/590"⟩, ⟨10, "DU/2009/1240"⟩, ⟨11, "DU/1964/93"⟩, ⟨12, "DU/2015/978"⟩, ⟨13, "DU/2003/535"⟩, ⟨14, "DU/2007/343"⟩, ⟨15, "DU/2007/590"⟩, ⟨17, "DU/2001/1381"⟩, ⟨17, "DU/2019/1214"⟩, ⟨22, "DU/1960/168"⟩, ⟨133, "DU/2001/1381"⟩, ⟨135, "DU/2002/1204"⟩, ⟨142, "DU/2019/1214"⟩, ⟨208, "DU/2019/2019"⟩, ⟨262, "DU/2000/1099"⟩, ⟨262, "DU/1964/93"⟩, ⟨294, "DU/2022/655"⟩, ⟨296, "DU/2022/655"⟩, ⟨356, "DU/2013/21"⟩, ⟨371, "DU/2016/2259"⟩, ⟨385, "DU/2019/2019"⟩, ⟨390, "DU/2019/2019"⟩, ⟨415, "DU/2006/1592"⟩, ⟨439, "DU/1964/93"⟩, ⟨460, "DU/1964/93"⟩, ⟨466, "DU/1997/679"⟩, ⟨480, "DU/2022/655"⟩, ⟨581, "DU/2010/1228"⟩, ⟨621, "DU/2008/1570"⟩, ⟨640, "DU/1997/679"⟩, ⟨641, "DU/1997/679"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨642, "DU/2010/1496"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_255
