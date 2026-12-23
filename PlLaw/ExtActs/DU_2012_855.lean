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
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2018/646"⟩, ⟨3, "DU/2018/649"⟩, ⟨5, "DU/1997/939"⟩, ⟨10, "DU/2004/1546"⟩, ⟨17, "DU/1982/210"⟩, ⟨21, "DU/2006/1119"⟩, ⟨24, "DU/2017/2486"⟩, ⟨26, "DU/1997/939"⟩, ⟨27, "DU/1997/939"⟩, ⟨28, "DU/2011/1175"⟩, ⟨31, "DU/2011/1175"⟩, ⟨43, "DU/1997/939"⟩, ⟨44, "DU/2007/331"⟩, ⟨61, "DU/1982/210"⟩, ⟨78, "DU/1960/168"⟩, ⟨86, "DU/1982/210"⟩, ⟨100, "DU/2011/1175"⟩, ⟨101, "DU/2011/1175"⟩, ⟨106, "DU/1997/939"⟩, ⟨107, "DU/1997/939"⟩, ⟨108, "DU/1997/939"⟩, ⟨109, "DU/1997/926"⟩, ⟨110, "DU/2023/180"⟩, ⟨112, "DU/2004/535"⟩, ⟨113, "DU/1997/926"⟩, ⟨114, "DU/2017/648"⟩, ⟨115, "DU/2011/1175"⟩, ⟨116, "DU/2011/1175"⟩, ⟨122, "DU/1997/939"⟩, ⟨124, "DU/1990/179"⟩, ⟨125, "DU/2001/1353"⟩, ⟨126, "DU/1996/491"⟩, ⟨127, "DU/1990/462"⟩, ⟨128, "DU/1997/602"⟩, ⟨132, "DU/1964/296"⟩, ⟨136, "DU/2018/771"⟩, ⟨137, "DU/2013/1289"⟩, ⟨142, "DU/2016/1947"⟩, ⟨146, "DU/2007/331"⟩, ⟨147, "DU/2015/1348"⟩, ⟨150, "DU/2006/708"⟩, ⟨153, "DU/2002/676"⟩, ⟨154, "DU/2016/996"⟩, ⟨157, "DU/2020/374"⟩, ⟨158, "DU/2021/1177"⟩, ⟨173, "DU/2003/873"⟩, ⟨193, "DU/2018/1629"⟩, ⟨200, "DU/1964/93"⟩, ⟨203, "DU/2002/1679"⟩, ⟨208, "DU/1997/939"⟩, ⟨209, "DU/1997/939"⟩, ⟨211, "DU/2011/1175"⟩, ⟨216, "DU/1997/939"⟩, ⟨216, "DU/2011/1175"⟩, ⟨223, "DU/1964/296"⟩, ⟨230, "DU/1997/939"⟩, ⟨242, "DU/1997/553"⟩, ⟨245, "DU/1997/553"⟩, ⟨246, "DU/1997/555"⟩, ⟨247, "DU/1997/553"⟩, ⟨248, "DU/1997/553"⟩, ⟨251, "DU/1997/555"⟩, ⟨255, "DU/1997/555"⟩, ⟨258, "DU/1997/939"⟩, ⟨276, "DU/1982/210"⟩, ⟨295, "DU/1997/939"⟩, ⟨298, "DU/2017/1089"⟩, ⟨312, "DU/1960/168"⟩, ⟨389, "DU/2002/1679"⟩, ⟨390, "DU/1964/296"⟩, ⟨390, "DU/2011/887"⟩, ⟨390, "DU/2019/1622"⟩, ⟨390, "DU/2020/321"⟩, ⟨390, "DU/2021/432"⟩, ⟨390, "DU/2022/1358"⟩, ⟨390, "DU/2023/1407"⟩, ⟨391, "DU/1997/926"⟩, ⟨392, "DU/2004/535"⟩, ⟨393, "DU/1997/939"⟩, ⟨394, "DU/1997/939"⟩, ⟨402, "DU/2016/996"⟩, ⟨414, "DU/2016/996"⟩, ⟨417, "DU/2016/996"⟩, ⟨432, "DU/1997/939"⟩, ⟨436, "DU/1997/939"⟩, ⟨437, "DU/1997/939"⟩, ⟨438, "DU/1997/939"⟩, ⟨439, "DU/2011/715"⟩, ⟨482, "DU/1994/591"⟩, ⟨483, "DU/1994/591"⟩, ⟨484, "DU/1994/591"⟩, ⟨485, "DU/2005/1539"⟩, ⟨486, "DU/1997/939"⟩, ⟨490, "DU/2005/1538"⟩, ⟨494, "DU/1982/210"⟩, ⟨516, "DU/1982/210"⟩, ⟨549, "DU/1997/939"⟩, ⟨562, "DU/1960/168"⟩, ⟨573, "DU/1982/210"⟩, ⟨614, "DU/2006/1119"⟩, ⟨622, "DU/2011/1175"⟩, ⟨627, "DU/2011/1175"⟩, ⟨713, "DU/2019/2019"⟩, ⟨720, "DU/1997/939"⟩, ⟨831, "DU/2011/1175"⟩, ⟨832, "DU/2011/1175"⟩, ⟨833, "DU/2011/1175"⟩, ⟨837, "DU/2002/1679"⟩, ⟨858, "DU/1982/210"⟩, ⟨861, "DU/1960/168"⟩, ⟨871, "DU/1960/168"⟩, ⟨896, "DU/2016/996"⟩, ⟨899, "DU/1960/168"⟩, ⟨900, "DU/2002/1270"⟩, ⟨904, "DU/2000/1252"⟩, ⟨905, "DU/1982/210"⟩, ⟨906, "DU/1974/141"⟩, ⟨907, "DU/1982/210"⟩, ⟨914, "DU/2016/996"⟩, ⟨923, "DU/1994/591"⟩, ⟨923, "DU/2016/996"⟩, ⟨925, "DU/2016/996"⟩, ⟨949, "DU/2016/996"⟩, ⟨964, "DU/1997/939"⟩, ⟨965, "DU/2005/1539"⟩, ⟨972, "DU/2004/871"⟩, ⟨977, "DU/1964/93"⟩, ⟨979, "DU/1964/93"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1029, "DU/1996/2"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2012_855
