import PlLaw.Ext

/-! DU/2001/1353: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1353
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1997/24" => .obowiazujacy
  | "DU/1997/539" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/724" => .obowiazujacy
  | "DU/1997/740" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/1117" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1411" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2005/1493" => .obowiazujacy
  | "DU/2005/1537" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2016/904" => .obowiazujacy
  | "DU/2017/1086" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | "DU/2019/53" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨32, "DU/2016/904"⟩, ⟨57, "DU/1997/740"⟩, ⟨64, "DU/1998/1117"⟩, ⟨65, "DU/2020/2320"⟩, ⟨65, "DU/2016/904"⟩, ⟨106, "DU/2010/1228"⟩, ⟨127, "DU/2022/655"⟩, ⟨137, "DU/2010/1228"⟩, ⟨214, "DU/1998/1117"⟩, ⟨298, "DU/2005/1493"⟩, ⟨303, "DU/1997/776"⟩, ⟨314, "DU/1990/179"⟩, ⟨327, "DU/1990/179"⟩, ⟨328, "DU/1990/179"⟩, ⟨343, "DU/1964/296"⟩, ⟨366, "DU/1964/296"⟩, ⟨385, "DU/1964/93"⟩, ⟨388, "DU/1997/724"⟩, ⟨409, "DU/1964/296"⟩, ⟨413, "DU/1964/296"⟩, ⟨446, "DU/2013/628"⟩, ⟨460, "DU/2019/125"⟩, ⟨461, "DU/2019/125"⟩, ⟨487, "DU/2024/1221"⟩, ⟨488, "DU/2012/1529"⟩, ⟨489, "DU/2002/1204"⟩, ⟨516, "DU/2024/1221"⟩, ⟨517, "DU/2024/1221"⟩, ⟨535, "DU/1997/554"⟩, ⟨536, "DU/2003/1568"⟩, ⟨536, "DU/1983/173"⟩, ⟨536, "DU/2017/1086"⟩, ⟨536, "DU/1997/24"⟩, ⟨536, "DU/1997/539"⟩, ⟨537, "DU/2005/1411"⟩, ⟨538, "DU/2005/1485"⟩, ⟨540, "DU/1999/930"⟩, ⟨567, "DU/2018/646"⟩, ⟨623, "DU/2022/655"⟩, ⟨634, "DU/2019/53"⟩, ⟨647, "DU/2012/855"⟩, ⟨648, "DU/1997/939"⟩, ⟨649, "DU/1998/887"⟩, ⟨650, "DU/2000/1099"⟩, ⟨651, "DU/2004/1546"⟩, ⟨652, "DU/2005/1538"⟩, ⟨653, "DU/2015/1844"⟩, ⟨654, "DU/1997/934"⟩, ⟨655, "DU/2005/1537"⟩, ⟨656, "DU/2022/1488"⟩, ⟨660, "DU/1995/702"⟩, ⟨661, "DU/1997/926"⟩, ⟨662, "DU/1997/939"⟩, ⟨663, "DU/1998/887"⟩, ⟨664, "DU/2000/1099"⟩, ⟨665, "DU/2004/1546"⟩, ⟨666, "DU/2005/1538"⟩, ⟨667, "DU/2015/1844"⟩, ⟨679, "DU/2013/628"⟩, ⟨680, "DU/2013/628"⟩, ⟨681, "DU/2013/628"⟩, ⟨727, "DU/2013/628"⟩, ⟨728, "DU/2013/628"⟩, ⟨729, "DU/2013/628"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1353
