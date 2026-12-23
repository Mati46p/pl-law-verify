import PlLaw.Ext

/-! DU/2015/1844: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1844
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1989/195" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1996/491" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1999/1063" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/1151" => .uchylony
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2004/1207" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2010/530" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2013/1289" => .obowiazujacy
  | "DU/2014/827" => .obowiazujacy
  | "DU/2015/1348" => .obowiazujacy
  | "DU/2015/238" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2017/2486" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/2215" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨11, "DU/2003/1152"⟩, ⟨19, "DU/2003/1152"⟩, ⟨39, "DU/2018/649"⟩, ⟨41, "DU/2000/1037"⟩, ⟨46, "DU/1994/591"⟩, ⟨51, "DU/2018/646"⟩, ⟨52, "DU/2018/646"⟩, ⟨59, "DU/2018/649"⟩, ⟨76, "DU/1997/939"⟩, ⟨77, "DU/1997/939"⟩, ⟨101, "DU/2005/1539"⟩, ⟨105, "DU/2014/827"⟩, ⟨117, "DU/2018/649"⟩, ⟨118, "DU/2018/649"⟩, ⟨122, "DU/1994/591"⟩, ⟨130, "DU/2017/2486"⟩, ⟨161, "DU/1997/939"⟩, ⟨162, "DU/2004/1546"⟩, ⟨163, "DU/1997/934"⟩, ⟨164, "DU/2018/2215"⟩, ⟨211, "DU/2003/1152"⟩, ⟨275, "DU/2004/1207"⟩, ⟨275, "DU/2018/2215"⟩, ⟨296, "DU/2018/2215"⟩, ⟨298, "DU/2018/2215"⟩, ⟨314, "DU/2018/2215"⟩, ⟨386, "DU/1997/602"⟩, ⟨408, "DU/1990/179"⟩, ⟨409, "DU/1996/491"⟩, ⟨411, "DU/1990/462"⟩, ⟨412, "DU/2006/708"⟩, ⟨413, "DU/2002/676"⟩, ⟨414, "DU/2001/1353"⟩, ⟨416, "DU/2013/1289"⟩, ⟨419, "DU/2016/1947"⟩, ⟨423, "DU/1999/1063"⟩, ⟨442, "DU/1997/602"⟩, ⟨443, "DU/2010/530"⟩, ⟨445, "DU/2006/1119"⟩, ⟨446, "DU/1997/926"⟩, ⟨452, "DU/1990/179"⟩, ⟨453, "DU/1996/491"⟩, ⟨454, "DU/1990/462"⟩, ⟨455, "DU/2006/708"⟩, ⟨456, "DU/2002/676"⟩, ⟨457, "DU/2001/1353"⟩, ⟨613, "DU/2005/1538"⟩, ⟨748, "DU/2018/1668"⟩, ⟨776, "DU/2000/1037"⟩, ⟨790, "DU/2000/1037"⟩, ⟨810, "DU/2005/1538"⟩, ⟨812, "DU/2005/1538"⟩, ⟨813, "DU/2005/1538"⟩, ⟨814, "DU/2005/1538"⟩, ⟨822, "DU/2000/1037"⟩, ⟨824, "DU/2015/238"⟩, ⟨829, "DU/2005/1539"⟩, ⟨836, "DU/2005/1538"⟩, ⟨888, "DU/2012/1529"⟩, ⟨888, "DU/2020/2320"⟩, ⟨903, "DU/2000/1037"⟩, ⟨904, "DU/1964/93"⟩, ⟨907, "DU/1994/591"⟩, ⟨920, "DU/2000/1037"⟩, ⟨1006, "DU/2000/1037"⟩, ⟨1117, "DU/1964/296"⟩, ⟨1133, "DU/2000/1037"⟩, ⟨1140, "DU/2000/1037"⟩, ⟨1184, "DU/2000/1037"⟩, ⟨1191, "DU/2000/1037"⟩, ⟨1362, "DU/1974/141"⟩, ⟨1604, "DU/2000/1037"⟩, ⟨1624, "DU/2018/649"⟩, ⟨1786, "DU/2000/1037"⟩, ⟨1983, "DU/2005/1538"⟩, ⟨1986, "DU/1964/93"⟩, ⟨1987, "DU/2005/1538"⟩, ⟨2204, "DU/2018/2215"⟩, ⟨2288, "DU/2015/1348"⟩, ⟨2314, "DU/2000/1037"⟩, ⟨2322, "DU/2000/1037"⟩, ⟨2449, "DU/2000/1037"⟩, ⟨2452, "DU/2000/1037"⟩, ⟨2456, "DU/1960/168"⟩, ⟨2484, "DU/1974/141"⟩, ⟨2541, "DU/2000/1037"⟩, ⟨2558, "DU/2000/1037"⟩, ⟨2576, "DU/2000/1037"⟩, ⟨2578, "DU/2000/1037"⟩, ⟨2579, "DU/2000/1037"⟩, ⟨2786, "DU/2020/2320"⟩, ⟨2799, "DU/2018/646"⟩, ⟨2827, "DU/2018/646"⟩, ⟨2884, "DU/1994/591"⟩, ⟨2898, "DU/2000/1037"⟩, ⟨2916, "DU/1960/168"⟩, ⟨2917, "DU/2005/1539"⟩, ⟨3085, "DU/1997/939"⟩, ⟨3405, "DU/1989/195"⟩, ⟨3709, "DU/1964/93"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3710, "DU/2003/1151"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1844
