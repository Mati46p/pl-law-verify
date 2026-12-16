import PlLaw.Ext

/-! DU/2012/855: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2012_855
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1996/2" => .uchylony
  | "DU/1996/491" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/1252" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2004/871" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/715" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2013/1289" => .obowiazujacy
  | "DU/2015/1348" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2017/2486" => .obowiazujacy
  | "DU/2017/648" => .obowiazujacy
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2018/771" => .obowiazujacy
  | "DU/2019/1622" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/321" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2021/1177" => .obowiazujacy
  | "DU/2021/432" => .obowiazujacy
  | "DU/2022/1358" => .obowiazujacy
  | "DU/2023/1407" => .obowiazujacy
  | "DU/2023/180" => .obowiazujacy
  | "DU/2023/1843" => .obowiazujacy
  | "DU/2025/1069" => .obowiazujacy
  | "DU/2025/1170" => .obowiazujacy
  | "DU/2025/1191" => .obowiazujacy
  | "DU/2025/820" => .obowiazujacy
  | "DU/2026/331" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2018/646"⟩, ⟨3, "DU/2018/649"⟩, ⟨5, "DU/1997/939"⟩, ⟨10, "DU/2004/1546"⟩, ⟨17, "DU/1982/210"⟩, ⟨21, "DU/2006/1119"⟩, ⟨23, "DU/2017/2486"⟩, ⟨25, "DU/1997/939"⟩, ⟨26, "DU/1997/939"⟩, ⟨27, "DU/2011/1175"⟩, ⟨30, "DU/2011/1175"⟩, ⟨42, "DU/1997/939"⟩, ⟨43, "DU/2007/331"⟩, ⟨60, "DU/1982/210"⟩, ⟨77, "DU/1960/168"⟩, ⟨85, "DU/1982/210"⟩, ⟨99, "DU/2011/1175"⟩, ⟨100, "DU/2011/1175"⟩, ⟨105, "DU/1997/939"⟩, ⟨106, "DU/1997/939"⟩, ⟨107, "DU/1997/939"⟩, ⟨108, "DU/1997/926"⟩, ⟨109, "DU/2023/180"⟩, ⟨110, "DU/2004/535"⟩, ⟨111, "DU/2017/648"⟩, ⟨112, "DU/2011/1175"⟩, ⟨113, "DU/2011/1175"⟩, ⟨119, "DU/1997/939"⟩, ⟨121, "DU/1990/179"⟩, ⟨122, "DU/2001/1353"⟩, ⟨123, "DU/1996/491"⟩, ⟨124, "DU/1990/462"⟩, ⟨125, "DU/1997/602"⟩, ⟨129, "DU/1964/296"⟩, ⟨130, "DU/2018/771"⟩, ⟨131, "DU/2013/1289"⟩, ⟨137, "DU/2016/1947"⟩, ⟨141, "DU/2007/331"⟩, ⟨142, "DU/2015/1348"⟩, ⟨145, "DU/2006/708"⟩, ⟨148, "DU/2002/676"⟩, ⟨149, "DU/2016/996"⟩, ⟨152, "DU/2020/374"⟩, ⟨153, "DU/2021/1177"⟩, ⟨168, "DU/2003/873"⟩, ⟨187, "DU/2018/1629"⟩, ⟨195, "DU/1964/93"⟩, ⟨198, "DU/2002/1679"⟩, ⟨203, "DU/1997/939"⟩, ⟨204, "DU/1997/939"⟩, ⟨206, "DU/2011/1175"⟩, ⟨211, "DU/1997/939"⟩, ⟨211, "DU/2011/1175"⟩, ⟨218, "DU/1964/296"⟩, ⟨225, "DU/1997/939"⟩, ⟨237, "DU/1997/553"⟩, ⟨240, "DU/1997/553"⟩, ⟨241, "DU/1997/555"⟩, ⟨242, "DU/1997/553"⟩, ⟨243, "DU/1997/553"⟩, ⟨246, "DU/1997/555"⟩, ⟨250, "DU/1997/555"⟩, ⟨253, "DU/1997/939"⟩, ⟨271, "DU/1982/210"⟩, ⟨280, "DU/2016/996"⟩, ⟨290, "DU/1997/939"⟩, ⟨293, "DU/2017/1089"⟩, ⟨307, "DU/1960/168"⟩, ⟨376, "DU/2016/996"⟩, ⟨385, "DU/2002/1679"⟩, ⟨386, "DU/1964/296"⟩, ⟨386, "DU/2011/887"⟩, ⟨386, "DU/2019/1622"⟩, ⟨386, "DU/2020/321"⟩, ⟨386, "DU/2021/432"⟩, ⟨386, "DU/2022/1358"⟩, ⟨386, "DU/2023/1407"⟩, ⟨387, "DU/1997/926"⟩, ⟨388, "DU/2004/535"⟩, ⟨389, "DU/1997/939"⟩, ⟨390, "DU/1997/939"⟩, ⟨398, "DU/2016/996"⟩, ⟨410, "DU/2016/996"⟩, ⟨413, "DU/2016/996"⟩, ⟨428, "DU/1997/939"⟩, ⟨432, "DU/1997/939"⟩, ⟨433, "DU/1997/939"⟩, ⟨434, "DU/1997/939"⟩, ⟨435, "DU/2011/715"⟩, ⟨478, "DU/1994/591"⟩, ⟨479, "DU/1994/591"⟩, ⟨480, "DU/1994/591"⟩, ⟨481, "DU/2005/1539"⟩, ⟨482, "DU/1997/939"⟩, ⟨486, "DU/2005/1538"⟩, ⟨490, "DU/1982/210"⟩, ⟨512, "DU/1982/210"⟩, ⟨545, "DU/1997/939"⟩, ⟨558, "DU/1960/168"⟩, ⟨569, "DU/1982/210"⟩, ⟨586, "DU/2026/331"⟩, ⟨608, "DU/2006/1119"⟩, ⟨616, "DU/2011/1175"⟩, ⟨621, "DU/2011/1175"⟩, ⟨707, "DU/2019/2019"⟩, ⟨714, "DU/1997/939"⟩, ⟨826, "DU/2011/1175"⟩, ⟨827, "DU/2011/1175"⟩, ⟨828, "DU/2011/1175"⟩, ⟨832, "DU/2002/1679"⟩, ⟨853, "DU/1982/210"⟩, ⟨856, "DU/1960/168"⟩, ⟨866, "DU/1960/168"⟩, ⟨891, "DU/2016/996"⟩, ⟨894, "DU/1960/168"⟩, ⟨895, "DU/2002/1270"⟩, ⟨899, "DU/2000/1252"⟩, ⟨900, "DU/1982/210"⟩, ⟨901, "DU/1974/141"⟩, ⟨902, "DU/1982/210"⟩, ⟨909, "DU/2016/996"⟩, ⟨918, "DU/1994/591"⟩, ⟨918, "DU/2016/996"⟩, ⟨920, "DU/2016/996"⟩, ⟨944, "DU/2016/996"⟩, ⟨959, "DU/1997/939"⟩, ⟨960, "DU/2005/1539"⟩, ⟨967, "DU/2004/871"⟩, ⟨972, "DU/1964/93"⟩, ⟨974, "DU/1964/93"⟩, ⟨1025, "DU/2025/1069"⟩, ⟨1031, "DU/2025/820"⟩, ⟨1033, "DU/2025/1170"⟩, ⟨1035, "DU/2025/1191"⟩, ⟨1038, "DU/2023/1843"⟩, ⟨1043, "DU/1994/591"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1022, "DU/1996/2"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2012_855
