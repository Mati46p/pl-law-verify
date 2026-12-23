import PlLaw.Ext

/-! DU/2022/830: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_830
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2008/1458" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/1243" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2014/498" => .obowiazujacy
  | "DU/2017/1824" => .uchylony
  | "DU/2017/1909" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2019/53" => .obowiazujacy
  | "DU/2020/1672" => .obowiazujacy
  | "DU/2020/2400" => .uchylony
  | "DU/2020/374" => .obowiazujacy
  | "DU/2021/1108" => .uchylony
  | "DU/2021/1128" => .uchylony
  | "DU/2021/1129" => .uchylony
  | "DU/2021/1292" => .obowiazujacy
  | "DU/2021/1491" => .obowiazujacy
  | "DU/2021/1559" => .obowiazujacy
  | "DU/2021/1598" => .obowiazujacy
  | "DU/2021/1660" => .uchylony
  | "DU/2021/1800" => .uchylony
  | "DU/2021/1805" => .uchylony
  | "DU/2021/1918" => .obowiazujacy
  | "DU/2021/1923" => .uchylony
  | "DU/2021/1977" => .uchylony
  | "DU/2021/1997" => .obowiazujacy
  | "DU/2021/2052" => .obowiazujacy
  | "DU/2021/2054" => .obowiazujacy
  | "DU/2021/2095" => .uchylony
  | "DU/2021/2120" => .obowiazujacy
  | "DU/2021/2232" => .obowiazujacy
  | "DU/2021/2269" => .obowiazujacy
  | "DU/2021/2354" => .uchylony
  | "DU/2021/2439" => .uchylony
  | "DU/2021/2447" => .obowiazujacy
  | "DU/2021/432" => .obowiazujacy
  | "DU/2021/510" => .uchylony
  | "DU/2021/666" => .uchylony
  | "DU/2021/735" => .uchylony
  | "DU/2021/790" => .uchylony
  | "DU/2022/25" => .obowiazujacy
  | "DU/2022/350" => .obowiazujacy
  | "DU/2022/393" => .uchylony
  | "DU/2022/445" => .uchylony
  | "DU/2022/459" => .uchylony
  | "DU/2022/530" => .uchylony
  | "DU/2022/551" => .uchylony
  | "DU/2022/574" => .uchylony
  | "DU/2022/583" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2022/682" => .obowiazujacy
  | "DU/2022/683" => .obowiazujacy
  | "DU/2022/684" => .obowiazujacy
  | "DU/2022/690" => .uchylony
  | "DU/2022/764" => .obowiazujacy
  | "DU/2022/807" => .obowiazujacy
  | "DU/2022/91" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2022/583"⟩, ⟨0, "DU/2022/682"⟩, ⟨0, "DU/2022/683"⟩, ⟨0, "DU/2022/684"⟩, ⟨111, "DU/1964/296"⟩, ⟨112, "DU/1991/350"⟩, ⟨117, "DU/1992/86"⟩, ⟨118, "DU/1995/439"⟩, ⟨123, "DU/2021/1559"⟩, ⟨123, "DU/2021/2232"⟩, ⟨123, "DU/2022/583"⟩, ⟨123, "DU/2022/655"⟩, ⟨123, "DU/1997/152"⟩, ⟨127, "DU/1997/484"⟩, ⟨128, "DU/2021/2447"⟩, ⟨128, "DU/1997/939"⟩, ⟨128, "DU/2021/432"⟩, ⟨128, "DU/2022/583"⟩, ⟨129, "DU/2021/2120"⟩, ⟨129, "DU/2001/1381"⟩, ⟨132, "DU/2021/1918"⟩, ⟨132, "DU/2022/583"⟩, ⟨132, "DU/2003/1176"⟩, ⟨148, "DU/2022/91"⟩, ⟨148, "DU/2022/655"⟩, ⟨148, "DU/2022/764"⟩, ⟨148, "DU/2006/1635"⟩, ⟨149, "DU/2010/1427"⟩, ⟨150, "DU/2021/1292"⟩, ⟨150, "DU/2022/655"⟩, ⟨150, "DU/2011/657"⟩, ⟨151, "DU/2022/583"⟩, ⟨151, "DU/2011/1039"⟩, ⟨156, "DU/2022/583"⟩, ⟨156, "DU/2011/1243"⟩, ⟨157, "DU/2022/91"⟩, ⟨157, "DU/2022/583"⟩, ⟨157, "DU/2013/1650"⟩, ⟨180, "DU/2017/1909"⟩, ⟨183, "DU/2021/1997"⟩, ⟨183, "DU/2022/350"⟩, ⟨183, "DU/2022/655"⟩, ⟨183, "DU/2019/53"⟩, ⟨191, "DU/2020/374"⟩, ⟨192, "DU/2022/684"⟩, ⟨193, "DU/2020/1672"⟩, ⟨193, "DU/2014/498"⟩, ⟨195, "DU/2008/1458"⟩, ⟨207, "DU/2021/1598"⟩, ⟨207, "DU/2021/2054"⟩, ⟨207, "DU/2021/2269"⟩, ⟨207, "DU/2022/25"⟩, ⟨207, "DU/2019/2019"⟩, ⟨209, "DU/2019/2019"⟩, ⟨210, "DU/2021/1491"⟩, ⟨210, "DU/2021/2052"⟩, ⟨210, "DU/1960/168"⟩, ⟨217, "DU/2022/583"⟩, ⟨217, "DU/2022/655"⟩, ⟨217, "DU/2022/682"⟩, ⟨217, "DU/2022/807"⟩, ⟨217, "DU/2018/1668"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨111, "DU/2021/1805"⟩, ⟨112, "DU/2021/1128"⟩, ⟨117, "DU/2021/1800"⟩, ⟨118, "DU/2022/459"⟩, ⟨123, "DU/2021/790"⟩, ⟨127, "DU/2022/445"⟩, ⟨128, "DU/2021/2439"⟩, ⟨129, "DU/2021/1977"⟩, ⟨132, "DU/2021/1108"⟩, ⟨140, "DU/2022/690"⟩, ⟨140, "DU/2004/1001"⟩, ⟨148, "DU/2021/1923"⟩, ⟨149, "DU/2021/510"⟩, ⟨150, "DU/2021/666"⟩, ⟨151, "DU/2022/551"⟩, ⟨156, "DU/2017/1824"⟩, ⟨157, "DU/2021/2354"⟩, ⟨180, "DU/2022/393"⟩, ⟨183, "DU/2021/1660"⟩, ⟨191, "DU/2021/2095"⟩, ⟨195, "DU/2022/530"⟩, ⟨207, "DU/2021/1129"⟩, ⟨210, "DU/2021/735"⟩, ⟨217, "DU/2022/574"⟩, ⟨217, "DU/2020/2400"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_830
