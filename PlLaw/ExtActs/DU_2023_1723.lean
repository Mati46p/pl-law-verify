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
def okRefs : List ExtRef := [⟨0, "DU/1990/462"⟩, ⟨2, "DU/1990/462"⟩, ⟨2, "DU/1995/702"⟩, ⟨2, "DU/2000/1099"⟩, ⟨2, "DU/2003/535"⟩, ⟨2, "DU/2004/871"⟩, ⟨2, "DU/2005/1539"⟩, ⟨2, "DU/2005/1538"⟩, ⟨2, "DU/2009/11"⟩, ⟨2, "DU/2011/1175"⟩, ⟨2, "DU/2015/1348"⟩, ⟨2, "DU/2015/1844"⟩, ⟨2, "DU/2017/2486"⟩, ⟨2, "DU/2020/374"⟩, ⟨2, "DU/2021/2054"⟩, ⟨2, "DU/2022/1488"⟩, ⟨5, "DU/1991/350"⟩, ⟨11, "DU/1992/86"⟩, ⟨24, "DU/1995/702"⟩, ⟨27, "DU/1997/939"⟩, ⟨66, "DU/2011/1175"⟩, ⟨97, "DU/2005/1538"⟩, ⟨131, "DU/2005/1538"⟩, ⟨148, "DU/2000/959"⟩, ⟨149, "DU/2000/1099"⟩, ⟨176, "DU/1990/462"⟩, ⟨178, "DU/2000/1252"⟩, ⟨187, "DU/2001/1351"⟩, ⟨188, "DU/2003/535"⟩, ⟨191, "DU/2003/1152"⟩, ⟨234, "DU/2004/871"⟩, ⟨235, "DU/2004/1546"⟩, ⟨244, "DU/2004/1546"⟩, ⟨438, "DU/2006/708"⟩, ⟨445, "DU/2005/1539"⟩, ⟨502, "DU/2005/1537"⟩, ⟨563, "DU/2005/1538"⟩, ⟨566, "DU/1997/939"⟩, ⟨583, "DU/1994/591"⟩, ⟨603, "DU/2015/238"⟩, ⟨739, "DU/1997/939"⟩, ⟨856, "DU/2006/708"⟩, ⟨857, "DU/2006/1119"⟩, ⟨875, "DU/1997/741"⟩, ⟨921, "DU/2006/1119"⟩, ⟨937, "DU/1960/168"⟩, ⟨957, "DU/1960/168"⟩, ⟨963, "DU/1960/168"⟩, ⟨967, "DU/2009/11"⟩, ⟨975, "DU/2012/855"⟩, ⟨976, "DU/1990/462"⟩, ⟨978, "DU/2011/715"⟩, ⟨978, "DU/1997/939"⟩, ⟨979, "DU/2011/1175"⟩, ⟨1124, "DU/2015/238"⟩, ⟨1131, "DU/1994/591"⟩, ⟨1134, "DU/2015/978"⟩, ⟨1135, "DU/2005/1538"⟩, ⟨1139, "DU/2015/1240"⟩, ⟨1142, "DU/2015/1348"⟩, ⟨1143, "DU/2015/1513"⟩, ⟨1144, "DU/2015/1844"⟩, ⟨1146, "DU/1990/462"⟩, ⟨1164, "DU/2018/2215"⟩, ⟨1177, "DU/2000/1037"⟩, ⟨1209, "DU/2016/1947"⟩, ⟨1210, "DU/2017/1089"⟩, ⟨1211, "DU/2002/1204"⟩, ⟨1212, "DU/2002/1204"⟩, ⟨1223, "DU/2017/2486"⟩, ⟨1234, "DU/2003/1152"⟩, ⟨1234, "DU/2015/1844"⟩, ⟨1274, "DU/2018/723"⟩, ⟨1275, "DU/2005/1538"⟩, ⟨1285, "DU/2018/2215"⟩, ⟨1288, "DU/2020/374"⟩, ⟨1289, "DU/2021/2054"⟩, ⟨1290, "DU/2021/2328"⟩, ⟨1291, "DU/2022/1488"⟩, ⟨1292, "DU/1990/462"⟩, ⟨1300, "DU/2022/2339"⟩, ⟨1305, "DU/2023/825"⟩, ⟨1308, "DU/2023/1059"⟩, ⟨1325, "DU/2018/2243"⟩, ⟨1372, "DU/2002/1204"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨237, "DU/2004/1001"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1723
