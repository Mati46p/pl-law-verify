import PlLaw.Ext

/-! DU/2023/1860: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1860
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/149" => .obowiazujacy
  | "DU/1996/491" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2001/509" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/709" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2016/177" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/2261" => .obowiazujacy
  | "DU/2016/904" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/770" => .obowiazujacy
  | "DU/2018/771" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2021/1693" => .uchylony
  | "DU/2022/1166" => .uchylony
  | "DU/2022/1184" => .uchylony
  | "DU/2022/1268" => .obowiazujacy
  | "DU/2022/1375" => .uchylony
  | "DU/2022/1520" => .uchylony
  | "DU/2022/1700" => .obowiazujacy
  | "DU/2022/1900" => .uchylony
  | "DU/2022/2309" => .uchylony
  | "DU/2022/2487" => .uchylony
  | "DU/2022/2600" => .obowiazujacy
  | "DU/2022/2632" => .uchylony
  | "DU/2023/1080" => .uchylony
  | "DU/2023/1088" => .obowiazujacy
  | "DU/2023/1109" => .uchylony
  | "DU/2023/1136" => .uchylony
  | "DU/2023/1144" => .uchylony
  | "DU/2023/1266" => .uchylony
  | "DU/2023/127" => .uchylony
  | "DU/2023/1327" => .uchylony
  | "DU/2023/1357" => .uchylony
  | "DU/2023/1360" => .uchylony
  | "DU/2023/1429" => .obowiazujacy
  | "DU/2023/1489" => .obowiazujacy
  | "DU/2023/1532" => .obowiazujacy
  | "DU/2023/1550" => .uchylony
  | "DU/2023/1586" => .obowiazujacy
  | "DU/2023/1606" => .obowiazujacy
  | "DU/2023/1615" => .obowiazujacy
  | "DU/2023/1634" => .uchylony
  | "DU/2023/1667" => .obowiazujacy
  | "DU/2023/1683" => .uchylony
  | "DU/2023/1691" => .uchylony
  | "DU/2023/1705" => .obowiazujacy
  | "DU/2023/171" => .uchylony
  | "DU/2023/1723" => .obowiazujacy
  | "DU/2023/1834" => .obowiazujacy
  | "DU/2023/1843" => .obowiazujacy
  | "DU/2023/217" => .uchylony
  | "DU/2023/240" => .obowiazujacy
  | "DU/2023/285" => .uchylony
  | "DU/2023/289" => .obowiazujacy
  | "DU/2023/303" => .uchylony
  | "DU/2023/347" => .obowiazujacy
  | "DU/2023/403" => .obowiazujacy
  | "DU/2023/615" => .uchylony
  | "DU/2023/641" => .obowiazujacy
  | "DU/2023/66" => .uchylony
  | "DU/2023/81" => .uchylony
  | "DU/2023/818" => .obowiazujacy
  | "DU/2023/825" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2023/1429"⟩, ⟨0, "DU/2023/1606"⟩, ⟨0, "DU/2023/1615"⟩, ⟨0, "DU/2023/1667"⟩, ⟨0, "DU/1964/296"⟩, ⟨46, "DU/2001/1070"⟩, ⟨74, "DU/1997/555"⟩, ⟨107, "DU/2022/1268"⟩, ⟨107, "DU/1982/124"⟩, ⟨108, "DU/1982/145"⟩, ⟨109, "DU/1990/179"⟩, ⟨110, "DU/2023/1088"⟩, ⟨110, "DU/2023/1489"⟩, ⟨110, "DU/2023/1723"⟩, ⟨110, "DU/1990/462"⟩, ⟨111, "DU/1991/149"⟩, ⟨112, "DU/2022/2600"⟩, ⟨112, "DU/1996/491"⟩, ⟨113, "DU/2022/2600"⟩, ⟨113, "DU/2023/818"⟩, ⟨113, "DU/2023/1606"⟩, ⟨113, "DU/1997/557"⟩, ⟨130, "DU/2001/509"⟩, ⟨131, "DU/2001/1353"⟩, ⟨132, "DU/2023/1834"⟩, ⟨132, "DU/2002/676"⟩, ⟨133, "DU/2023/1705"⟩, ⟨133, "DU/2002/1270"⟩, ⟨134, "DU/2023/825"⟩, ⟨134, "DU/2023/1723"⟩, ⟨134, "DU/2023/1843"⟩, ⟨134, "DU/2003/535"⟩, ⟨139, "DU/2023/1532"⟩, ⟨139, "DU/2005/1398"⟩, ⟨152, "DU/2023/240"⟩, ⟨152, "DU/2023/347"⟩, ⟨152, "DU/2023/1723"⟩, ⟨152, "DU/2023/1834"⟩, ⟨152, "DU/2006/708"⟩, ⟨153, "DU/2023/1834"⟩, ⟨153, "DU/2006/709"⟩, ⟨154, "DU/2010/523"⟩, ⟨155, "DU/2023/1723"⟩, ⟨155, "DU/2015/978"⟩, ⟨156, "DU/2023/1429"⟩, ⟨156, "DU/2016/177"⟩, ⟨191, "DU/2023/1489"⟩, ⟨191, "DU/2023/1834"⟩, ⟨191, "DU/2016/904"⟩, ⟨192, "DU/2016/1947"⟩, ⟨193, "DU/2016/2261"⟩, ⟨197, "DU/2022/2600"⟩, ⟨197, "DU/2023/240"⟩, ⟨197, "DU/2023/347"⟩, ⟨197, "DU/2023/641"⟩, ⟨197, "DU/2023/1586"⟩, ⟨197, "DU/2018/138"⟩, ⟨198, "DU/2018/770"⟩, ⟨207, "DU/2018/771"⟩, ⟨212, "DU/2023/1429"⟩, ⟨212, "DU/2023/1723"⟩, ⟨212, "DU/2020/374"⟩, ⟨216, "DU/2020/2320"⟩, ⟨238, "DU/2022/1700"⟩, ⟨238, "DU/2023/289"⟩, ⟨247, "DU/2022/2600"⟩, ⟨247, "DU/2023/403"⟩, ⟨247, "DU/2023/1834"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/1550"⟩, ⟨46, "DU/2023/217"⟩, ⟨74, "DU/2022/1375"⟩, ⟨107, "DU/2022/1184"⟩, ⟨108, "DU/2022/1166"⟩, ⟨109, "DU/2023/171"⟩, ⟨110, "DU/2023/1080"⟩, ⟨111, "DU/2021/1693"⟩, ⟨112, "DU/2022/2487"⟩, ⟨113, "DU/2023/127"⟩, ⟨130, "DU/2023/303"⟩, ⟨131, "DU/2023/1266"⟩, ⟨132, "DU/2023/1136"⟩, ⟨133, "DU/2023/1634"⟩, ⟨134, "DU/2022/1520"⟩, ⟨139, "DU/2023/1144"⟩, ⟨152, "DU/2022/1900"⟩, ⟨153, "DU/2023/81"⟩, ⟨154, "DU/2023/1683"⟩, ⟨155, "DU/2022/2309"⟩, ⟨156, "DU/2023/1360"⟩, ⟨191, "DU/2022/2632"⟩, ⟨192, "DU/2023/615"⟩, ⟨193, "DU/2023/1109"⟩, ⟨197, "DU/2023/66"⟩, ⟨198, "DU/2023/1357"⟩, ⟨207, "DU/2023/1691"⟩, ⟨212, "DU/2023/1327"⟩, ⟨216, "DU/2023/285"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1860
