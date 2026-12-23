import PlLaw.Ext

/-! DU/2023/1723: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1723
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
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
def okRefs : List ExtRef := [⟨0, "DU/1990/462"⟩, ⟨5, "DU/1991/350"⟩, ⟨11, "DU/1992/86"⟩, ⟨23, "DU/1995/702"⟩, ⟨26, "DU/1997/939"⟩, ⟨145, "DU/2000/959"⟩, ⟨146, "DU/2000/1099"⟩, ⟨174, "DU/2000/1252"⟩, ⟨183, "DU/2001/1351"⟩, ⟨184, "DU/2003/535"⟩, ⟨187, "DU/2003/1152"⟩, ⟨229, "DU/2004/871"⟩, ⟨239, "DU/2004/1546"⟩, ⟨433, "DU/2005/1539"⟩, ⟨490, "DU/2005/1537"⟩, ⟨550, "DU/2005/1538"⟩, ⟨553, "DU/1997/939"⟩, ⟨831, "DU/2006/708"⟩, ⟨832, "DU/2006/1119"⟩, ⟨913, "DU/1960/168"⟩, ⟨933, "DU/1960/168"⟩, ⟨943, "DU/2009/11"⟩, ⟨951, "DU/2012/855"⟩, ⟨954, "DU/2011/715"⟩, ⟨955, "DU/2011/1175"⟩, ⟨1100, "DU/2015/238"⟩, ⟨1107, "DU/1994/591"⟩, ⟨1110, "DU/2015/978"⟩, ⟨1115, "DU/2015/1240"⟩, ⟨1118, "DU/2015/1348"⟩, ⟨1119, "DU/2015/1513"⟩, ⟨1120, "DU/2015/1844"⟩, ⟨1185, "DU/2016/1947"⟩, ⟨1186, "DU/2017/1089"⟩, ⟨1189, "DU/2002/1204"⟩, ⟨1199, "DU/2017/2486"⟩, ⟨1250, "DU/2018/723"⟩, ⟨1261, "DU/2018/2215"⟩, ⟨1264, "DU/2020/374"⟩, ⟨1265, "DU/2021/2054"⟩, ⟨1266, "DU/2021/2328"⟩, ⟨1267, "DU/2022/1488"⟩, ⟨1276, "DU/2022/2339"⟩, ⟨1281, "DU/2023/825"⟩, ⟨1284, "DU/2023/1059"⟩, ⟨1301, "DU/2018/2243"⟩, ⟨1347, "DU/2002/1204"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨232, "DU/2004/1001"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1723
