import PlLaw.Ext

/-! DU/2020/322: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_322
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1985/49" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/811" => .obowiazujacy
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2003/1750" => .uchylony
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2011/322" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2015/1916" => .obowiazujacy
  | "DU/2015/1926" => .obowiazujacy
  | "DU/2018/2231" => .uchylony
  | "DU/2019/1040" => .uchylony
  | "DU/2019/1043" => .obowiazujacy
  | "DU/2019/1225" => .uchylony
  | "DU/2019/1239" => .uchylony
  | "DU/2019/1403" => .obowiazujacy
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/1579" => .obowiazujacy
  | "DU/2019/1655" => .obowiazujacy
  | "DU/2019/1666" => .uchylony
  | "DU/2019/1726" => .obowiazujacy
  | "DU/2019/1792" => .uchylony
  | "DU/2019/1818" => .obowiazujacy
  | "DU/2019/2020" => .obowiazujacy
  | "DU/2019/2365" => .uchylony
  | "DU/2019/330" => .uchylony
  | "DU/2019/499" => .uchylony
  | "DU/2019/59" => .uchylony
  | "DU/2019/701" => .uchylony
  | "DU/2019/706" => .uchylony
  | "DU/2019/730" => .obowiazujacy
  | "DU/2019/852" => .uchylony
  | "DU/2020/150" => .obowiazujacy
  | "DU/2020/265" => .uchylony
  | "DU/2020/283" => .uchylony
  | "DU/2020/284" => .obowiazujacy
  | "DU/2020/285" => .obowiazujacy
  | "DU/2020/306" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1985/49"⟩, ⟨20, "DU/2020/284"⟩, ⟨20, "DU/2001/18"⟩, ⟨31, "DU/2001/811"⟩, ⟨32, "DU/2001/1381"⟩, ⟨35, "DU/2019/2020"⟩, ⟨35, "DU/2003/1176"⟩, ⟨38, "DU/2019/1655"⟩, ⟨38, "DU/2019/1818"⟩, ⟨38, "DU/2005/1485"⟩, ⟨39, "DU/2020/284"⟩, ⟨39, "DU/2006/1592"⟩, ⟨42, "DU/2020/284"⟩, ⟨42, "DU/2008/1227"⟩, ⟨43, "DU/2019/1495"⟩, ⟨43, "DU/2020/284"⟩, ⟨43, "DU/2008/1570"⟩, ⟨46, "DU/2020/284"⟩, ⟨46, "DU/2011/322"⟩, ⟨47, "DU/2019/730"⟩, ⟨47, "DU/2019/1403"⟩, ⟨47, "DU/2019/1579"⟩, ⟨47, "DU/2020/150"⟩, ⟨47, "DU/2020/284"⟩, ⟨47, "DU/2013/21"⟩, ⟨48, "DU/2015/1916"⟩, ⟨51, "DU/2015/1926"⟩, ⟨56, "DU/2019/730"⟩, ⟨56, "DU/2019/1726"⟩, ⟨69, "DU/2020/285"⟩, ⟨69, "DU/2008/1505"⟩, ⟨70, "DU/2019/1043"⟩, ⟨70, "DU/2019/1495"⟩, ⟨70, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/59"⟩, ⟨20, "DU/2019/1792"⟩, ⟨31, "DU/2019/706"⟩, ⟨32, "DU/2019/499"⟩, ⟨35, "DU/2019/1666"⟩, ⟨38, "DU/2019/852"⟩, ⟨39, "DU/2020/306"⟩, ⟨42, "DU/2020/283"⟩, ⟨43, "DU/2019/1239"⟩, ⟨46, "DU/2019/1225"⟩, ⟨47, "DU/2019/701"⟩, ⟨48, "DU/2019/2365"⟩, ⟨51, "DU/2018/2231"⟩, ⟨56, "DU/2019/330"⟩, ⟨56, "DU/2003/1750"⟩, ⟨69, "DU/2020/265"⟩, ⟨70, "DU/2019/1040"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_322
