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
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2015/238" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2017/2486" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/2215" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2024/1565" => .obowiazujacy
  | "DU/2024/1863" => .obowiazujacy
  | "DU/2025/1069" => .obowiazujacy
  | "DU/2025/1216" => .obowiazujacy
  | "DU/2025/146" => .obowiazujacy
  | "DU/2025/820" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨11, "DU/2003/1152"⟩, ⟨19, "DU/2003/1152"⟩, ⟨38, "DU/2018/649"⟩, ⟨40, "DU/2000/1037"⟩, ⟨45, "DU/1994/591"⟩, ⟨50, "DU/2018/646"⟩, ⟨51, "DU/2018/646"⟩, ⟨58, "DU/2018/649"⟩, ⟨74, "DU/1997/939"⟩, ⟨75, "DU/1997/939"⟩, ⟨99, "DU/2005/1539"⟩, ⟨103, "DU/2014/827"⟩, ⟨115, "DU/2018/649"⟩, ⟨116, "DU/2018/649"⟩, ⟨120, "DU/1994/591"⟩, ⟨128, "DU/2017/2486"⟩, ⟨159, "DU/1997/939"⟩, ⟨160, "DU/2004/1546"⟩, ⟨161, "DU/1997/934"⟩, ⟨162, "DU/2018/2215"⟩, ⟨208, "DU/2003/1152"⟩, ⟨271, "DU/2004/1207"⟩, ⟨271, "DU/2018/2215"⟩, ⟨292, "DU/2018/2215"⟩, ⟨294, "DU/2018/2215"⟩, ⟨310, "DU/2018/2215"⟩, ⟨381, "DU/1997/602"⟩, ⟨403, "DU/1990/179"⟩, ⟨404, "DU/1996/491"⟩, ⟨406, "DU/1990/462"⟩, ⟨407, "DU/2006/708"⟩, ⟨408, "DU/2002/676"⟩, ⟨409, "DU/2001/1353"⟩, ⟨411, "DU/2013/1289"⟩, ⟨414, "DU/2016/1947"⟩, ⟨418, "DU/1999/1063"⟩, ⟨437, "DU/1997/602"⟩, ⟨438, "DU/2010/530"⟩, ⟨440, "DU/2006/1119"⟩, ⟨446, "DU/1990/179"⟩, ⟨447, "DU/1996/491"⟩, ⟨448, "DU/1990/462"⟩, ⟨449, "DU/2006/708"⟩, ⟨450, "DU/2002/676"⟩, ⟨451, "DU/2001/1353"⟩, ⟨606, "DU/2005/1538"⟩, ⟨741, "DU/2018/1668"⟩, ⟨769, "DU/2000/1037"⟩, ⟨783, "DU/2000/1037"⟩, ⟨804, "DU/2005/1538"⟩, ⟨806, "DU/2005/1538"⟩, ⟨807, "DU/2005/1538"⟩, ⟨808, "DU/2005/1538"⟩, ⟨816, "DU/2000/1037"⟩, ⟨818, "DU/2015/238"⟩, ⟨823, "DU/2005/1539"⟩, ⟨882, "DU/2012/1529"⟩, ⟨882, "DU/2020/2320"⟩, ⟨899, "DU/2000/1037"⟩, ⟨900, "DU/1964/93"⟩, ⟨903, "DU/1994/591"⟩, ⟨916, "DU/2000/1037"⟩, ⟨1003, "DU/2000/1037"⟩, ⟨1114, "DU/1964/296"⟩, ⟨1130, "DU/2000/1037"⟩, ⟨1137, "DU/2000/1037"⟩, ⟨1181, "DU/2000/1037"⟩, ⟨1188, "DU/2000/1037"⟩, ⟨1361, "DU/1974/141"⟩, ⟨1602, "DU/2000/1037"⟩, ⟨1622, "DU/2018/649"⟩, ⟨1782, "DU/2000/1037"⟩, ⟨1978, "DU/2005/1538"⟩, ⟨1981, "DU/1964/93"⟩, ⟨1982, "DU/2005/1538"⟩, ⟨2200, "DU/2018/2215"⟩, ⟨2281, "DU/2015/1348"⟩, ⟨2307, "DU/2000/1037"⟩, ⟨2315, "DU/2000/1037"⟩, ⟨2443, "DU/2000/1037"⟩, ⟨2446, "DU/2000/1037"⟩, ⟨2450, "DU/1960/168"⟩, ⟨2478, "DU/1974/141"⟩, ⟨2535, "DU/2000/1037"⟩, ⟨2552, "DU/2000/1037"⟩, ⟨2570, "DU/2000/1037"⟩, ⟨2572, "DU/2000/1037"⟩, ⟨2573, "DU/2000/1037"⟩, ⟨2779, "DU/2020/2320"⟩, ⟨2792, "DU/2018/646"⟩, ⟨2820, "DU/2018/646"⟩, ⟨2875, "DU/1994/591"⟩, ⟨2889, "DU/2000/1037"⟩, ⟨2907, "DU/1960/168"⟩, ⟨2907, "DU/2005/1539"⟩, ⟨3075, "DU/1997/939"⟩, ⟨3396, "DU/1989/195"⟩, ⟨3632, "DU/1964/93"⟩, ⟨3639, "DU/2015/1844"⟩, ⟨3688, "DU/2024/1565"⟩, ⟨3692, "DU/2025/820"⟩, ⟨3693, "DU/2025/1216"⟩, ⟨3694, "DU/2025/1069"⟩, ⟨3699, "DU/2024/1863"⟩, ⟨3700, "DU/2025/146"⟩, ⟨3715, "DU/1994/591"⟩, ⟨3716, "DU/2003/1152"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3633, "DU/2003/1151"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1844
