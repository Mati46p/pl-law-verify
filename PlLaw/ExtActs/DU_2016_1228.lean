import PlLaw.Ext

/-! DU/2016/1228: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1228
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1989/195" => .obowiazujacy
  | "DU/1997/117" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2000/1250" => .obowiazujacy
  | "DU/2000/1321" => .obowiazujacy
  | "DU/2000/959" => .obowiazujacy
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2003/1590" => .uchylony
  | "DU/2003/2275" => .uchylony
  | "DU/2004/1807" => .uchylony
  | "DU/2004/535" => .obowiazujacy
  | "DU/2004/622" => .obowiazujacy
  | "DU/2004/94" => .uchylony
  | "DU/2004/963" => .obowiazujacy
  | "DU/2005/115" => .obowiazujacy
  | "DU/2006/1045" => .obowiazujacy
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2006/546" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2009/1323" => .uchylony
  | "DU/2009/710" => .uchylony
  | "DU/2010/679" => .uchylony
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2013/186" => .uchylony
  | "DU/2013/194" => .uchylony
  | "DU/2014/1662" => .obowiazujacy
  | "DU/2014/398" => .uchylony
  | "DU/2014/424" => .uchylony
  | "DU/2014/752" => .uchylony
  | "DU/2014/873" => .uchylony
  | "DU/2015/1125" => .uchylony
  | "DU/2015/1649" => .obowiazujacy
  | "DU/2015/1830" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2015/1893" => .obowiazujacy
  | "DU/2015/1918" => .obowiazujacy
  | "DU/2015/322" => .uchylony
  | "DU/2015/584" => .uchylony
  | "DU/2015/594" => .uchylony
  | "DU/2015/613" => .uchylony
  | "DU/2015/858" => .uchylony
  | "DU/2015/876" => .uchylony
  | "DU/2015/990" => .uchylony
  | "DU/2016/1052" => .obowiazujacy
  | "DU/2016/1165" => .obowiazujacy
  | "DU/2016/1206" => .obowiazujacy
  | "DU/2016/17" => .uchylony
  | "DU/2016/223" => .uchylony
  | "DU/2016/50" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2016/599" => .uchylony
  | "DU/2016/65" => .obowiazujacy
  | "DU/2016/655" => .uchylony
  | "DU/2016/710" => .uchylony
  | "DU/2016/846" => .obowiazujacy
  | "DU/2016/868" => .obowiazujacy
  | "DU/2016/960" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2015/1649"⟩, ⟨0, "DU/2015/1844"⟩, ⟨0, "DU/2015/1893"⟩, ⟨0, "DU/2016/65"⟩, ⟨0, "DU/2004/622"⟩, ⟨122, "DU/2016/868"⟩, ⟨122, "DU/1966/151"⟩, ⟨127, "DU/2014/1662"⟩, ⟨127, "DU/1989/195"⟩, ⟨128, "DU/1997/926"⟩, ⟨134, "DU/1999/930"⟩, ⟨139, "DU/2000/959"⟩, ⟨140, "DU/2000/1250"⟩, ⟨146, "DU/2016/1165"⟩, ⟨146, "DU/2000/1321"⟩, ⟨147, "DU/2002/1360"⟩, ⟨152, "DU/2014/1662"⟩, ⟨177, "DU/2016/542"⟩, ⟨180, "DU/2016/50"⟩, ⟨185, "DU/2016/846"⟩, ⟨185, "DU/2016/960"⟩, ⟨185, "DU/2016/1052"⟩, ⟨185, "DU/2016/1206"⟩, ⟨185, "DU/2004/535"⟩, ⟨218, "DU/2004/963"⟩, ⟨218, "DU/2005/115"⟩, ⟨218, "DU/2006/546"⟩, ⟨227, "DU/2006/546"⟩, ⟨233, "DU/2015/1893"⟩, ⟨233, "DU/2006/1045"⟩, ⟨234, "DU/2015/1893"⟩, ⟨234, "DU/2016/65"⟩, ⟨234, "DU/2006/1225"⟩, ⟨237, "DU/2009/11"⟩, ⟨293, "DU/2015/1918"⟩, ⟨293, "DU/2016/542"⟩, ⟨296, "DU/2014/1916"⟩, ⟨296, "DU/2015/1764"⟩, ⟨296, "DU/2015/1830"⟩, ⟨296, "DU/2015/1893"⟩, ⟨296, "DU/2011/1175"⟩, ⟨297, "DU/2016/542"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2015/858"⟩, ⟨122, "DU/2016/599"⟩, ⟨127, "DU/2009/710"⟩, ⟨128, "DU/2015/613"⟩, ⟨134, "DU/2013/186"⟩, ⟨139, "DU/2016/223"⟩, ⟨140, "DU/2013/194"⟩, ⟨146, "DU/2015/1125"⟩, ⟨147, "DU/2016/655"⟩, ⟨152, "DU/2014/424"⟩, ⟨152, "DU/2003/1590"⟩, ⟨177, "DU/2015/322"⟩, ⟨177, "DU/2003/2275"⟩, ⟨180, "DU/2016/17"⟩, ⟨180, "DU/2004/94"⟩, ⟨185, "DU/2016/710"⟩, ⟨226, "DU/2015/584"⟩, ⟨226, "DU/2004/1807"⟩, ⟨233, "DU/2014/398"⟩, ⟨234, "DU/2015/594"⟩, ⟨237, "DU/2014/752"⟩, ⟨268, "DU/2015/990"⟩, ⟨268, "DU/2009/1323"⟩, ⟨293, "DU/2015/876"⟩, ⟨293, "DU/2010/679"⟩, ⟨296, "DU/2014/873"⟩, ⟨299, "DU/1997/117"⟩, ⟨300, "DU/1997/117"⟩, ⟨303, "DU/1997/117"⟩, ⟨304, "DU/1997/117"⟩, ⟨309, "DU/1997/117"⟩, ⟨313, "DU/1997/117"⟩, ⟨314, "DU/1997/117"⟩, ⟨317, "DU/1997/117"⟩, ⟨318, "DU/1997/117"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1228
