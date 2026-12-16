import PlLaw.Ext

/-! DU/2018/649: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_649
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1984/272" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1991/91" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/740" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/1545" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/2702" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/1111" => .obowiazujacy
  | "DU/2005/1365" => .uchylony
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2008/1055" => .obowiazujacy
  | "DU/2009/1540" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/1367" => .obowiazujacy
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2015/1569" => .obowiazujacy
  | "DU/2016/65" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/1293" => .obowiazujacy
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/650" => .obowiazujacy
  | "DU/2018/771" => .obowiazujacy
  | "DU/2019/1214" => .obowiazujacy
  | "DU/2021/1641" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2024/1222" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/2018/646"⟩, ⟨21, "DU/2016/65"⟩, ⟨28, "DU/2013/1650"⟩, ⟨36, "DU/2006/1043"⟩, ⟨37, "DU/2013/1650"⟩, ⟨38, "DU/2021/1641"⟩, ⟨41, "DU/2013/1650"⟩, ⟨42, "DU/2013/1650"⟩, ⟨60, "DU/2007/331"⟩, ⟨95, "DU/1984/272"⟩, ⟨96, "DU/1991/91"⟩, ⟨97, "DU/1993/34"⟩, ⟨98, "DU/1997/152"⟩, ⟨99, "DU/1997/44"⟩, ⟨100, "DU/1997/602"⟩, ⟨101, "DU/1997/740"⟩, ⟨103, "DU/2001/43"⟩, ⟨104, "DU/2019/1214"⟩, ⟨105, "DU/2001/1371"⟩, ⟨106, "DU/2001/1381"⟩, ⟨107, "DU/2001/1545"⟩, ⟨108, "DU/2002/1112"⟩, ⟨109, "DU/2003/789"⟩, ⟨110, "DU/2003/873"⟩, ⟨111, "DU/2004/593"⟩, ⟨111, "DU/2024/1221"⟩, ⟨112, "DU/2004/2135"⟩, ⟨113, "DU/2005/1111"⟩, ⟨115, "DU/2005/1399"⟩, ⟨116, "DU/2006/1410"⟩, ⟨117, "DU/2008/1055"⟩, ⟨118, "DU/2009/1540"⟩, ⟨119, "DU/2011/654"⟩, ⟨120, "DU/2011/1039"⟩, ⟨121, "DU/2011/1368"⟩, ⟨122, "DU/2011/1367"⟩, ⟨123, "DU/2012/1529"⟩, ⟨124, "DU/2015/1569"⟩, ⟨125, "DU/2017/59"⟩, ⟨125, "DU/1991/425"⟩, ⟨126, "DU/2017/1089"⟩, ⟨127, "DU/2018/1293"⟩, ⟨129, "DU/1997/926"⟩, ⟨132, "DU/2006/1119"⟩, ⟨135, "DU/2018/646"⟩, ⟨158, "DU/2000/1037"⟩, ⟨167, "DU/1997/939"⟩, ⟨182, "DU/2004/2702"⟩, ⟨216, "DU/1960/168"⟩, ⟨228, "DU/2018/646"⟩, ⟨256, "DU/2018/650"⟩, ⟨258, "DU/2018/771"⟩, ⟨259, "DU/2024/1222"⟩, ⟨261, "DU/2018/1669"⟩, ⟨263, "DU/2018/650"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨102, "DU/1997/882"⟩, ⟨114, "DU/2005/1365"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_649
