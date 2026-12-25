import PlLaw.Ext

/-! DU/2023/1723: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1723
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2000/1252" => .obowiazujacy
  | "DU/2000/959" => .obowiazujacy
  | "DU/2001/1351" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/871" => .obowiazujacy
  | "DU/2005/1537" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/715" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2015/1240" => .obowiazujacy
  | "DU/2015/1348" => .obowiazujacy
  | "DU/2015/1513" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2015/238" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2017/2486" => .obowiazujacy
  | "DU/2018/2215" => .obowiazujacy
  | "DU/2018/2243" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2021/2054" => .obowiazujacy
  | "DU/2021/2328" => .obowiazujacy
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2022/2339" => .obowiazujacy
  | "DU/2023/1059" => .obowiazujacy
  | "DU/2023/825" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1990/462"⟩, ⟨5, "DU/1991/350"⟩, ⟨11, "DU/1992/86"⟩, ⟨23, "DU/1995/702"⟩, ⟨26, "DU/1997/939"⟩, ⟨135, "DU/2000/959"⟩, ⟨136, "DU/2000/1099"⟩, ⟨164, "DU/2000/1252"⟩, ⟨173, "DU/2001/1351"⟩, ⟨174, "DU/2003/535"⟩, ⟨177, "DU/2003/1152"⟩, ⟨219, "DU/2004/871"⟩, ⟨229, "DU/2004/1546"⟩, ⟨423, "DU/2005/1539"⟩, ⟨480, "DU/2005/1537"⟩, ⟨540, "DU/2005/1538"⟩, ⟨543, "DU/1997/939"⟩, ⟨821, "DU/2006/708"⟩, ⟨822, "DU/2006/1119"⟩, ⟨856, "DU/2009/11"⟩, ⟨864, "DU/2012/855"⟩, ⟨867, "DU/2011/715"⟩, ⟨868, "DU/2011/1175"⟩, ⟨992, "DU/2015/238"⟩, ⟨999, "DU/1994/591"⟩, ⟨1002, "DU/2015/978"⟩, ⟨1007, "DU/2015/1240"⟩, ⟨1010, "DU/2015/1348"⟩, ⟨1011, "DU/2015/1513"⟩, ⟨1012, "DU/2015/1844"⟩, ⟨1077, "DU/2016/1947"⟩, ⟨1078, "DU/2017/1089"⟩, ⟨1090, "DU/2017/2486"⟩, ⟨1141, "DU/2018/723"⟩, ⟨1152, "DU/2018/2215"⟩, ⟨1155, "DU/2020/374"⟩, ⟨1156, "DU/2021/2054"⟩, ⟨1157, "DU/2021/2328"⟩, ⟨1158, "DU/2022/1488"⟩, ⟨1167, "DU/2022/2339"⟩, ⟨1172, "DU/2023/825"⟩, ⟨1175, "DU/2023/1059"⟩, ⟨1192, "DU/2018/2243"⟩, ⟨1238, "DU/2002/1204"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨222, "DU/2004/1001"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1723
