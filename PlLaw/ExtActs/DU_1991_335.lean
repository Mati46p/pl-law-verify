import PlLaw.Ext

/-! DU/1991/335: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1991_335
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/811" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2008/865" => .obowiazujacy
  | "DU/2009/1070" => .obowiazujacy
  | "DU/2009/666" => .obowiazujacy
  | "DU/2010/489" => .obowiazujacy
  | "DU/2011/322" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2015/1223" => .obowiazujacy
  | "DU/2015/1688" => .obowiazujacy
  | "DU/2015/881" => .obowiazujacy
  | "DU/2016/1340" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | "DU/2019/1680" => .obowiazujacy
  | "DU/2020/1339" => .obowiazujacy
  | "DU/2023/1719" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/2001/627"⟩, ⟨10, "DU/2015/881"⟩, ⟨11, "DU/2001/811"⟩, ⟨13, "DU/2015/1688"⟩, ⟨14, "DU/2009/666"⟩, ⟨15, "DU/2013/21"⟩, ⟨16, "DU/1996/622"⟩, ⟨31, "DU/2008/1227"⟩, ⟨35, "DU/2008/865"⟩, ⟨36, "DU/2023/1719"⟩, ⟨39, "DU/2011/322"⟩, ⟨45, "DU/2015/1223"⟩, ⟨48, "DU/2001/627"⟩, ⟨53, "DU/2017/1566"⟩, ⟨54, "DU/2016/1340"⟩, ⟨55, "DU/2010/489"⟩, ⟨56, "DU/2019/1680"⟩, ⟨57, "DU/2020/1339"⟩, ⟨58, "DU/2008/1459"⟩, ⟨58, "DU/2018/646"⟩, ⟨59, "DU/2009/1070"⟩, ⟨61, "DU/1971/114"⟩, ⟨111, "DU/1964/93"⟩, ⟨143, "DU/1991/131"⟩, ⟨144, "DU/1991/131"⟩, ⟨162, "DU/1991/131"⟩, ⟨177, "DU/2001/627"⟩, ⟨187, "DU/2018/646"⟩, ⟨191, "DU/1960/168"⟩, ⟨204, "DU/2008/1505"⟩, ⟨207, "DU/1982/214"⟩, ⟨224, "DU/2008/1505"⟩, ⟨225, "DU/2008/1505"⟩, ⟨273, "DU/2018/646"⟩, ⟨274, "DU/2018/646"⟩, ⟨285, "DU/1989/163"⟩, ⟨297, "DU/2013/628"⟩, ⟨299, "DU/1991/131"⟩, ⟨302, "DU/1991/131"⟩, ⟨303, "DU/1991/131"⟩, ⟨319, "DU/2019/125"⟩, ⟨354, "DU/2002/1270"⟩, ⟨387, "DU/2015/1223"⟩, ⟨392, "DU/2015/1223"⟩, ⟨395, "DU/2008/1227"⟩, ⟨410, "DU/2001/627"⟩, ⟨428, "DU/2001/627"⟩, ⟨446, "DU/2008/1227"⟩, ⟨447, "DU/2001/627"⟩, ⟨452, "DU/2002/1360"⟩, ⟨453, "DU/2002/1360"⟩, ⟨498, "DU/1983/173"⟩, ⟨508, "DU/2001/627"⟩, ⟨526, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1991_335
