import PlLaw.Ext

/-! DU/2019/1815: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1815
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/60" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/721" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | "DU/2017/1056" => .uchylony
  | "DU/2017/2062" => .uchylony
  | "DU/2017/2184" => .obowiazujacy
  | "DU/2018/1118" => .obowiazujacy
  | "DU/2018/1474" => .uchylony
  | "DU/2018/1614" => .uchylony
  | "DU/2018/1945" => .uchylony
  | "DU/2018/1954" => .uchylony
  | "DU/2018/2068" => .uchylony
  | "DU/2018/2081" => .uchylony
  | "DU/2018/2129" => .uchylony
  | "DU/2018/2161" => .obowiazujacy
  | "DU/2018/2244" => .obowiazujacy
  | "DU/2018/2340" => .obowiazujacy
  | "DU/2018/2383" => .obowiazujacy
  | "DU/2019/1043" => .obowiazujacy
  | "DU/2019/1186" => .uchylony
  | "DU/2019/125" => .obowiazujacy
  | "DU/2019/1396" => .uchylony
  | "DU/2019/1469" => .obowiazujacy
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/1501" => .obowiazujacy
  | "DU/2019/1524" => .obowiazujacy
  | "DU/2019/1553" => .obowiazujacy
  | "DU/2019/1571" => .obowiazujacy
  | "DU/2019/1589" => .obowiazujacy
  | "DU/2019/1622" => .obowiazujacy
  | "DU/2019/1649" => .obowiazujacy
  | "DU/2019/1655" => .obowiazujacy
  | "DU/2019/1696" => .obowiazujacy
  | "DU/2019/1712" => .obowiazujacy
  | "DU/2019/1716" => .obowiazujacy
  | "DU/2019/1802" => .obowiazujacy
  | "DU/2019/506" => .uchylony
  | "DU/2019/511" => .uchylony
  | "DU/2019/512" => .uchylony
  | "DU/2019/630" => .obowiazujacy
  | "DU/2019/730" => .obowiazujacy
  | "DU/2019/785" => .uchylony
  | "DU/2019/83" => .obowiazujacy
  | "DU/2019/869" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/1118"⟩, ⟨0, "DU/2010/675"⟩, ⟨49, "DU/2019/698"⟩, ⟨49, "DU/2019/730"⟩, ⟨49, "DU/2019/1495"⟩, ⟨49, "DU/2019/1716"⟩, ⟨49, "DU/1985/60"⟩, ⟨63, "DU/2019/1309"⟩, ⟨63, "DU/2019/1571"⟩, ⟨63, "DU/2019/1696"⟩, ⟨63, "DU/1990/95"⟩, ⟨66, "DU/2018/2161"⟩, ⟨66, "DU/2019/83"⟩, ⟨66, "DU/2019/125"⟩, ⟨66, "DU/1991/444"⟩, ⟨67, "DU/2019/1309"⟩, ⟨67, "DU/2019/1524"⟩, ⟨67, "DU/2019/1696"⟩, ⟨67, "DU/2019/1712"⟩, ⟨67, "DU/1994/414"⟩, ⟨80, "DU/2019/1571"⟩, ⟨80, "DU/1998/576"⟩, ⟨83, "DU/2019/1571"⟩, ⟨83, "DU/1998/578"⟩, ⟨86, "DU/2001/627"⟩, ⟨104, "DU/2003/717"⟩, ⟨113, "DU/2018/2244"⟩, ⟨113, "DU/2018/2340"⟩, ⟨113, "DU/2019/1696"⟩, ⟨113, "DU/2004/880"⟩, ⟨136, "DU/2019/1043"⟩, ⟨136, "DU/2019/1469"⟩, ⟨136, "DU/2019/1553"⟩, ⟨136, "DU/2019/1655"⟩, ⟨136, "DU/2019/1802"⟩, ⟨136, "DU/2005/1398"⟩, ⟨137, "DU/2005/1399"⟩, ⟨140, "DU/2019/630"⟩, ⟨140, "DU/2019/1501"⟩, ⟨140, "DU/2019/1589"⟩, ⟨140, "DU/2019/1712"⟩, ⟨140, "DU/2008/1227"⟩, ⟨143, "DU/2017/2184"⟩, ⟨148, "DU/2018/2161"⟩, ⟨148, "DU/2018/2383"⟩, ⟨152, "DU/2019/1622"⟩, ⟨152, "DU/2019/1649"⟩, ⟨152, "DU/2009/1240"⟩, ⟨173, "DU/2019/630"⟩, ⟨173, "DU/2019/1501"⟩, ⟨173, "DU/2019/1589"⟩, ⟨173, "DU/2019/1712"⟩, ⟨173, "DU/2008/1227"⟩, ⟨174, "DU/2019/1716"⟩, ⟨174, "DU/2003/721"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/2062"⟩, ⟨49, "DU/2018/2068"⟩, ⟨63, "DU/2019/506"⟩, ⟨66, "DU/2018/2129"⟩, ⟨67, "DU/2019/1186"⟩, ⟨80, "DU/2019/512"⟩, ⟨83, "DU/2019/511"⟩, ⟨86, "DU/2019/1396"⟩, ⟨104, "DU/2018/1945"⟩, ⟨113, "DU/2018/1614"⟩, ⟨118, "DU/2018/1954"⟩, ⟨118, "DU/2004/1800"⟩, ⟨136, "DU/2019/785"⟩, ⟨137, "DU/2017/1056"⟩, ⟨140, "DU/2018/2081"⟩, ⟨152, "DU/2019/869"⟩, ⟨173, "DU/2018/2081"⟩, ⟨174, "DU/2018/1474"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1815
