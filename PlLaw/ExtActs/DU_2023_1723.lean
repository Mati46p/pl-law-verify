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
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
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
def okRefs : List ExtRef := [⟨0, "DU/1990/462"⟩, ⟨2, "DU/1990/462"⟩, ⟨2, "DU/1995/702"⟩, ⟨2, "DU/2000/1099"⟩, ⟨2, "DU/2003/535"⟩, ⟨2, "DU/2004/871"⟩, ⟨2, "DU/2005/1539"⟩, ⟨2, "DU/2005/1538"⟩, ⟨2, "DU/2009/11"⟩, ⟨2, "DU/2011/1175"⟩, ⟨2, "DU/2015/1348"⟩, ⟨2, "DU/2015/1844"⟩, ⟨2, "DU/2017/2486"⟩, ⟨2, "DU/2020/374"⟩, ⟨2, "DU/2021/2054"⟩, ⟨2, "DU/2022/1488"⟩, ⟨5, "DU/1991/350"⟩, ⟨11, "DU/1992/86"⟩, ⟨24, "DU/1995/702"⟩, ⟨27, "DU/1997/939"⟩, ⟨66, "DU/2011/1175"⟩, ⟨87, "DU/2005/1538"⟩, ⟨121, "DU/2005/1538"⟩, ⟨138, "DU/2000/959"⟩, ⟨139, "DU/2000/1099"⟩, ⟨166, "DU/1990/462"⟩, ⟨168, "DU/2000/1252"⟩, ⟨177, "DU/2001/1351"⟩, ⟨178, "DU/2003/535"⟩, ⟨181, "DU/2003/1152"⟩, ⟨224, "DU/2004/871"⟩, ⟨225, "DU/2004/1546"⟩, ⟨234, "DU/2004/1546"⟩, ⟨428, "DU/2006/708"⟩, ⟨435, "DU/2005/1539"⟩, ⟨492, "DU/2005/1537"⟩, ⟨553, "DU/2005/1538"⟩, ⟨556, "DU/1997/939"⟩, ⟨573, "DU/1994/591"⟩, ⟨593, "DU/2015/238"⟩, ⟨729, "DU/1997/939"⟩, ⟨846, "DU/2006/708"⟩, ⟨847, "DU/2006/1119"⟩, ⟨864, "DU/1997/741"⟩, ⟨877, "DU/1960/168"⟩, ⟨881, "DU/2009/11"⟩, ⟨889, "DU/2012/855"⟩, ⟨890, "DU/1990/462"⟩, ⟨892, "DU/2011/715"⟩, ⟨892, "DU/1997/939"⟩, ⟨893, "DU/2011/1175"⟩, ⟨1017, "DU/2015/238"⟩, ⟨1024, "DU/1994/591"⟩, ⟨1027, "DU/2015/978"⟩, ⟨1028, "DU/2005/1538"⟩, ⟨1032, "DU/2015/1240"⟩, ⟨1035, "DU/2015/1348"⟩, ⟨1036, "DU/2015/1513"⟩, ⟨1037, "DU/2015/1844"⟩, ⟨1039, "DU/1990/462"⟩, ⟨1057, "DU/2018/2215"⟩, ⟨1070, "DU/2000/1037"⟩, ⟨1102, "DU/2016/1947"⟩, ⟨1103, "DU/2017/1089"⟩, ⟨1104, "DU/2002/1204"⟩, ⟨1105, "DU/2002/1204"⟩, ⟨1115, "DU/2017/2486"⟩, ⟨1126, "DU/2003/1152"⟩, ⟨1126, "DU/2015/1844"⟩, ⟨1166, "DU/2018/723"⟩, ⟨1167, "DU/2005/1538"⟩, ⟨1177, "DU/2018/2215"⟩, ⟨1180, "DU/2020/374"⟩, ⟨1181, "DU/2021/2054"⟩, ⟨1182, "DU/2021/2328"⟩, ⟨1183, "DU/2022/1488"⟩, ⟨1184, "DU/1990/462"⟩, ⟨1192, "DU/2022/2339"⟩, ⟨1197, "DU/2023/825"⟩, ⟨1200, "DU/2023/1059"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨227, "DU/2004/1001"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1723
