import PlLaw.Ext

/-! DU/2018/1693: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1693
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/59" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/91" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/591" => .uchylony
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/27" => .obowiazujacy
  | "DU/2001/747" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2003/1143" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1800" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/1493" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2009/100" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/679" => .uchylony
  | "DU/2011/1377" => .uchylony
  | "DU/2011/887" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2013/1289" => .obowiazujacy
  | "DU/2013/403" => .obowiazujacy
  | "DU/2014/1585" => .obowiazujacy
  | "DU/2015/1255" => .obowiazujacy
  | "DU/2016/1860" => .obowiazujacy
  | "DU/2016/868" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2017/67" => .uchylony
  | "DU/2018/416" => .obowiazujacy
  | "DU/2018/5" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/296"⟩, ⟨62, "DU/1964/93"⟩, ⟨179, "DU/1964/93"⟩, ⟨290, "DU/2015/1255"⟩, ⟨412, "DU/2012/1529"⟩, ⟨438, "DU/2012/1529"⟩, ⟨451, "DU/2012/1529"⟩, ⟨452, "DU/2012/1529"⟩, ⟨545, "DU/2012/1529"⟩, ⟨566, "DU/1964/93"⟩, ⟨575, "DU/2016/996"⟩, ⟨600, "DU/2003/535"⟩, ⟨864, "DU/1964/93"⟩, ⟨1556, "DU/2016/996"⟩, ⟨1605, "DU/2018/646"⟩, ⟨1608, "DU/2007/331"⟩, ⟨1633, "DU/2007/331"⟩, ⟨1634, "DU/2007/331"⟩, ⟨1638, "DU/2007/331"⟩, ⟨1647, "DU/1997/348"⟩, ⟨1670, "DU/2012/1529"⟩, ⟨1716, "DU/2001/747"⟩, ⟨1750, "DU/2013/403"⟩, ⟨2039, "DU/1964/93"⟩, ⟨2137, "DU/1964/59"⟩, ⟨2138, "DU/1964/59"⟩, ⟨2139, "DU/1964/59"⟩, ⟨2168, "DU/2018/416"⟩, ⟨2212, "DU/2005/1493"⟩, ⟨2260, "DU/2011/887"⟩, ⟨2262, "DU/2011/887"⟩, ⟨2266, "DU/1964/59"⟩, ⟨2311, "DU/2018/416"⟩, ⟨2383, "DU/1964/93"⟩, ⟨2384, "DU/2014/1585"⟩, ⟨2425, "DU/1964/93"⟩, ⟨2434, "DU/1964/93"⟩, ⟨2441, "DU/1964/93"⟩, ⟨2508, "DU/2018/5"⟩, ⟨2666, "DU/2014/1585"⟩, ⟨2701, "DU/1991/91"⟩, ⟨2707, "DU/1964/93"⟩, ⟨2815, "DU/1997/769"⟩, ⟨2824, "DU/1997/769"⟩, ⟨2935, "DU/2005/1538"⟩, ⟨2972, "DU/1964/59"⟩, ⟨3011, "DU/1966/151"⟩, ⟨3023, "DU/2005/1538"⟩, ⟨3094, "DU/2013/1289"⟩, ⟨3141, "DU/2009/100"⟩, ⟨3286, "DU/1997/939"⟩, ⟨3286, "DU/2012/855"⟩, ⟨3395, "DU/2001/1381"⟩, ⟨3402, "DU/2009/1240"⟩, ⟨3406, "DU/2004/593"⟩, ⟨3407, "DU/2004/2135"⟩, ⟨3409, "DU/2003/1143"⟩, ⟨3410, "DU/2001/27"⟩, ⟨3411, "DU/2009/1240"⟩, ⟨3416, "DU/1974/141"⟩, ⟨3417, "DU/1974/141"⟩, ⟨3420, "DU/2016/1860"⟩, ⟨3421, "DU/2011/887"⟩, ⟨3626, "DU/2011/887"⟩, ⟨3629, "DU/1998/1118"⟩, ⟨3635, "DU/1997/926"⟩, ⟨3636, "DU/2002/1679"⟩, ⟨3637, "DU/1997/926"⟩, ⟨3656, "DU/2012/1529"⟩, ⟨3696, "DU/1997/926"⟩, ⟨3754, "DU/2005/1538"⟩, ⟨3764, "DU/2005/1538"⟩, ⟨3769, "DU/2002/1679"⟩, ⟨3772, "DU/1997/769"⟩, ⟨4086, "DU/1997/926"⟩, ⟨4272, "DU/1964/93"⟩, ⟨4345, "DU/2016/868"⟩, ⟨4581, "DU/1991/91"⟩, ⟨4596, "DU/1997/939"⟩, ⟨4908, "DU/2003/789"⟩, ⟨4921, "DU/1997/943"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1609, "DU/2017/67"⟩, ⟨1670, "DU/2004/1800"⟩, ⟨1694, "DU/1997/591"⟩, ⟨3395, "DU/2010/679"⟩, ⟨3416, "DU/2004/1001"⟩, ⟨4092, "DU/2011/1377"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1693
