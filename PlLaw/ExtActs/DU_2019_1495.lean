import PlLaw.Ext

/-! DU/2019/1495: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1495
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1989/92" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/91" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/740" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/2000/948" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/747" => .obowiazujacy
  | "DU/2001/86" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/1207" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2005/114" => .obowiazujacy
  | "DU/2006/1353" => .obowiazujacy
  | "DU/2006/1539" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2007/1033" => .obowiazujacy
  | "DU/2007/343" => .obowiazujacy
  | "DU/2007/850" => .obowiazujacy
  | "DU/2008/1569" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1540" => .obowiazujacy
  | "DU/2009/740" => .obowiazujacy
  | "DU/2010/857" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/13" => .obowiazujacy
  | "DU/2011/529" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2014/827" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2016/1206" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2018/1162" => .obowiazujacy
  | "DU/2018/1563" => .obowiazujacy
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/2538" => .obowiazujacy
  | "DU/2018/317" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/647" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2019/1214" => .obowiazujacy
  | "DU/2019/622" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/93"⟩, ⟨5, "DU/1964/296"⟩, ⟨27, "DU/1966/151"⟩, ⟨28, "DU/1974/141"⟩, ⟨29, "DU/1985/60"⟩, ⟨33, "DU/1989/92"⟩, ⟨49, "DU/1991/91"⟩, ⟨60, "DU/1991/131"⟩, ⟨61, "DU/1991/350"⟩, ⟨65, "DU/1992/86"⟩, ⟨66, "DU/1993/34"⟩, ⟨67, "DU/1994/591"⟩, ⟨73, "DU/1995/702"⟩, ⟨74, "DU/1997/348"⟩, ⟨95, "DU/1997/740"⟩, ⟨98, "DU/1997/776"⟩, ⟨99, "DU/1997/934"⟩, ⟨108, "DU/1997/939"⟩, ⟨109, "DU/1997/926"⟩, ⟨113, "DU/1998/887"⟩, ⟨114, "DU/1998/930"⟩, ⟨119, "DU/2000/948"⟩, ⟨122, "DU/2001/18"⟩, ⟨125, "DU/2001/86"⟩, ⟨131, "DU/2001/627"⟩, ⟨132, "DU/2001/747"⟩, ⟨135, "DU/2001/1070"⟩, ⟨136, "DU/2001/1371"⟩, ⟨142, "DU/2001/1381"⟩, ⟨147, "DU/2002/1112"⟩, ⟨155, "DU/2003/535"⟩, ⟨159, "DU/2004/535"⟩, ⟨178, "DU/2004/1207"⟩, ⟨179, "DU/2004/1546"⟩, ⟨180, "DU/2005/114"⟩, ⟨184, "DU/2006/1353"⟩, ⟨187, "DU/2006/1539"⟩, ⟨188, "DU/2006/1635"⟩, ⟨193, "DU/2007/343"⟩, ⟨194, "DU/2007/850"⟩, ⟨195, "DU/2007/1033"⟩, ⟨198, "DU/2008/1570"⟩, ⟨204, "DU/2009/11"⟩, ⟨205, "DU/2008/1569"⟩, ⟨206, "DU/2009/740"⟩, ⟨207, "DU/2012/855"⟩, ⟨208, "DU/2009/1540"⟩, ⟨211, "DU/2010/857"⟩, ⟨212, "DU/2011/13"⟩, ⟨217, "DU/2011/529"⟩, ⟨220, "DU/2011/981"⟩, ⟨230, "DU/2011/1175"⟩, ⟨235, "DU/2012/1529"⟩, ⟨247, "DU/2014/827"⟩, ⟨248, "DU/2015/478"⟩, ⟨249, "DU/2016/996"⟩, ⟨254, "DU/2016/1206"⟩, ⟨257, "DU/2017/1566"⟩, ⟨258, "DU/2018/317"⟩, ⟨261, "DU/2018/646"⟩, ⟨270, "DU/2018/647"⟩, ⟨295, "DU/2018/649"⟩, ⟨300, "DU/2018/1162"⟩, ⟨303, "DU/2018/1563"⟩, ⟨306, "DU/2018/1629"⟩, ⟨318, "DU/1964/93"⟩, ⟨341, "DU/1964/93"⟩, ⟨369, "DU/2018/2538"⟩, ⟨371, "DU/2019/1214"⟩, ⟨377, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨156, "DU/2003/1966"⟩, ⟨370, "DU/2019/622"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1495
