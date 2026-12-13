import PlLaw.Ext

/-! DU/2016/2003: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_2003
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1985/49" => .obowiazujacy
  | "DU/1995/433" => .obowiazujacy
  | "DU/1996/356" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1065" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/811" => .obowiazujacy
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2008/271" => .uchylony
  | "DU/2010/489" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2012/591" => .uchylony
  | "DU/2014/1512" => .uchylony
  | "DU/2015/1322" => .obowiazujacy
  | "DU/2015/1412" => .uchylony
  | "DU/2015/1916" => .obowiazujacy
  | "DU/2015/1926" => .obowiazujacy
  | "DU/2015/806" => .uchylony
  | "DU/2016/1165" => .obowiazujacy
  | "DU/2016/1202" => .obowiazujacy
  | "DU/2016/1250" => .obowiazujacy
  | "DU/2016/1345" => .uchylony
  | "DU/2016/1489" => .uchylony
  | "DU/2016/1537" => .uchylony
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/1605" => .obowiazujacy
  | "DU/2016/1666" => .uchylony
  | "DU/2016/1789" => .obowiazujacy
  | "DU/2016/1807" => .obowiazujacy
  | "DU/2016/1823" => .obowiazujacy
  | "DU/2016/1836" => .uchylony
  | "DU/2016/1866" => .uchylony
  | "DU/2016/1920" => .obowiazujacy
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/1954" => .obowiazujacy
  | "DU/2016/207" => .uchylony
  | "DU/2016/224" => .uchylony
  | "DU/2016/353" => .uchylony
  | "DU/2016/437" => .obowiazujacy
  | "DU/2016/543" => .uchylony
  | "DU/2016/614" => .uchylony
  | "DU/2016/831" => .obowiazujacy
  | "DU/2016/961" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/1165"⟩, ⟨0, "DU/1985/49"⟩, ⟨7, "DU/2016/1948"⟩, ⟨7, "DU/1995/433"⟩, ⟨10, "DU/1996/356"⟩, ⟨10, "DU/1998/1065"⟩, ⟨10, "DU/2011/407"⟩, ⟨10, "DU/2011/654"⟩, ⟨13, "DU/1997/943"⟩, ⟨14, "DU/2001/18"⟩, ⟨17, "DU/2001/811"⟩, ⟨18, "DU/2001/1381"⟩, ⟨21, "DU/2003/1176"⟩, ⟨24, "DU/2016/1579"⟩, ⟨24, "DU/2016/1823"⟩, ⟨24, "DU/2016/1948"⟩, ⟨24, "DU/2016/1954"⟩, ⟨31, "DU/2016/437"⟩, ⟨31, "DU/2016/1948"⟩, ⟨31, "DU/2005/1485"⟩, ⟨32, "DU/2016/831"⟩, ⟨32, "DU/2016/961"⟩, ⟨32, "DU/2016/1250"⟩, ⟨32, "DU/2016/1579"⟩, ⟨32, "DU/2008/1227"⟩, ⟨33, "DU/2008/1570"⟩, ⟨34, "DU/2010/489"⟩, ⟨34, "DU/2016/1250"⟩, ⟨44, "DU/2016/1920"⟩, ⟨44, "DU/2010/675"⟩, ⟨54, "DU/2016/1202"⟩, ⟨54, "DU/2016/1789"⟩, ⟨54, "DU/2015/1322"⟩, ⟨57, "DU/2015/1916"⟩, ⟨58, "DU/2015/1926"⟩, ⟨72, "DU/1974/141"⟩, ⟨73, "DU/2016/1605"⟩, ⟨73, "DU/2016/1807"⟩, ⟨73, "DU/2016/1948"⟩, ⟨73, "DU/2008/1505"⟩, ⟨74, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2015/1412"⟩, ⟨7, "DU/2016/207"⟩, ⟨13, "DU/2016/543"⟩, ⟨14, "DU/2014/1512"⟩, ⟨17, "DU/2015/806"⟩, ⟨18, "DU/2008/271"⟩, ⟨21, "DU/2016/1836"⟩, ⟨24, "DU/2016/1489"⟩, ⟨24, "DU/2004/1800"⟩, ⟨31, "DU/2016/224"⟩, ⟨32, "DU/2016/353"⟩, ⟨33, "DU/2016/1866"⟩, ⟨34, "DU/2012/591"⟩, ⟨44, "DU/2016/1537"⟩, ⟨54, "DU/2016/614"⟩, ⟨72, "DU/2016/1666"⟩, ⟨73, "DU/2016/1345"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_2003
