import PlLaw.Ext

/-! DU/2016/1165: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1165
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1985/49" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/2000/1321" => .obowiazujacy
  | "DU/2002/1661" => .obowiazujacy
  | "DU/2004/1807" => .uchylony
  | "DU/2006/1199" => .obowiazujacy
  | "DU/2006/1200" => .obowiazujacy
  | "DU/2007/343" => .obowiazujacy
  | "DU/2007/589" => .obowiazujacy
  | "DU/2009/1323" => .uchylony
  | "DU/2011/1367" => .obowiazujacy
  | "DU/2011/1454" => .obowiazujacy
  | "DU/2012/1059" => .uchylony
  | "DU/2014/1695" => .uchylony
  | "DU/2014/1728" => .uchylony
  | "DU/2015/1125" => .uchylony
  | "DU/2015/1212" => .uchylony
  | "DU/2015/1240" => .obowiazujacy
  | "DU/2015/1273" => .obowiazujacy
  | "DU/2015/1412" => .uchylony
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2015/1855" => .obowiazujacy
  | "DU/2015/1893" => .obowiazujacy
  | "DU/2015/584" => .uchylony
  | "DU/2015/640" => .uchylony
  | "DU/2015/775" => .uchylony
  | "DU/2015/990" => .uchylony
  | "DU/2016/1020" => .obowiazujacy
  | "DU/2016/1052" => .obowiazujacy
  | "DU/2016/23" => .uchylony
  | "DU/2016/266" => .obowiazujacy
  | "DU/2016/290" => .uchylony
  | "DU/2016/352" => .uchylony
  | "DU/2016/437" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2016/544" => .obowiazujacy
  | "DU/2016/691" => .obowiazujacy
  | "DU/2016/720" => .uchylony
  | "DU/2016/868" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/348"⟩, ⟨78, "DU/1985/49"⟩, ⟨80, "DU/2016/691"⟩, ⟨80, "DU/1994/414"⟩, ⟨85, "DU/2000/1321"⟩, ⟨88, "DU/2015/1844"⟩, ⟨88, "DU/2015/1855"⟩, ⟨88, "DU/2016/437"⟩, ⟨88, "DU/2016/544"⟩, ⟨88, "DU/2016/1020"⟩, ⟨88, "DU/2002/1661"⟩, ⟨95, "DU/2016/266"⟩, ⟨95, "DU/2006/1199"⟩, ⟨105, "DU/2015/1361"⟩, ⟨105, "DU/2016/266"⟩, ⟨105, "DU/2016/542"⟩, ⟨105, "DU/2006/1200"⟩, ⟨111, "DU/2016/266"⟩, ⟨111, "DU/2016/1052"⟩, ⟨111, "DU/2007/343"⟩, ⟨199, "DU/2015/1240"⟩, ⟨199, "DU/2016/542"⟩, ⟨199, "DU/2016/691"⟩, ⟨199, "DU/2016/868"⟩, ⟨199, "DU/2007/589"⟩, ⟨201, "DU/2011/1367"⟩, ⟨201, "DU/2011/1454"⟩, ⟨201, "DU/2015/1273"⟩, ⟨201, "DU/2015/1893"⟩, ⟨201, "DU/2016/542"⟩, ⟨202, "DU/2016/1052"⟩, ⟨209, "DU/2016/868"⟩, ⟨209, "DU/2016/996"⟩, ⟨209, "DU/1960/168"⟩, ⟨234, "DU/1960/168"⟩, ⟨259, "DU/1960/168"⟩, ⟨269, "DU/2016/1052"⟩, ⟨270, "DU/2016/1052"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2012/1059"⟩, ⟨78, "DU/2015/1412"⟩, ⟨79, "DU/2016/720"⟩, ⟨79, "DU/1991/442"⟩, ⟨80, "DU/2016/290"⟩, ⟨85, "DU/2015/1125"⟩, ⟨88, "DU/2015/1212"⟩, ⟨89, "DU/2015/584"⟩, ⟨89, "DU/2004/1807"⟩, ⟨95, "DU/2015/775"⟩, ⟨105, "DU/2014/1728"⟩, ⟨111, "DU/2014/1695"⟩, ⟨111, "DU/2016/352"⟩, ⟨199, "DU/2015/640"⟩, ⟨200, "DU/2015/990"⟩, ⟨200, "DU/2009/1323"⟩, ⟨209, "DU/2016/23"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1165
