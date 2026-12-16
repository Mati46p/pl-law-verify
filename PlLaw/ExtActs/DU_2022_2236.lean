import PlLaw.Ext

/-! DU/2022/2236: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_2236
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/43" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2007/905" => .obowiazujacy
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2013/403" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1818" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/344" => .uchylony
  | "DU/2020/568" => .obowiazujacy
  | "DU/2021/679" => .obowiazujacy
  | "DU/2022/1191" => .uchylony
  | "DU/2022/1520" => .uchylony
  | "DU/2022/1692" => .obowiazujacy
  | "DU/2022/1967" => .obowiazujacy
  | "DU/2022/2236" => .obowiazujacy
  | "DU/2022/2647" => .uchylony
  | "DU/2022/311" => .obowiazujacy
  | "DU/2022/835" => .obowiazujacy
  | "DU/2023/1015" => .uchylony
  | "DU/2023/120" => .uchylony
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/1270" => .uchylony
  | "DU/2023/1394" => .obowiazujacy
  | "DU/2023/1414" => .obowiazujacy
  | "DU/2023/1463" => .obowiazujacy
  | "DU/2023/1497" => .uchylony
  | "DU/2023/1542" => .uchylony
  | "DU/2023/1570" => .uchylony
  | "DU/2023/1598" => .obowiazujacy
  | "DU/2023/1605" => .uchylony
  | "DU/2023/1630" => .uchylony
  | "DU/2023/1688" => .obowiazujacy
  | "DU/2023/1693" => .obowiazujacy
  | "DU/2023/1720" => .obowiazujacy
  | "DU/2023/1723" => .obowiazujacy
  | "DU/2023/1772" => .uchylony
  | "DU/2023/1790" => .obowiazujacy
  | "DU/2023/1843" => .obowiazujacy
  | "DU/2023/1852" => .obowiazujacy
  | "DU/2023/1859" => .obowiazujacy
  | "DU/2023/1860" => .obowiazujacy
  | "DU/2023/1941" => .uchylony
  | "DU/2023/2029" => .obowiazujacy
  | "DU/2023/221" => .uchylony
  | "DU/2023/2496" => .uchylony
  | "DU/2023/2760" => .obowiazujacy
  | "DU/2023/2805" => .uchylony
  | "DU/2023/295" => .obowiazujacy
  | "DU/2023/40" => .uchylony
  | "DU/2023/497" => .obowiazujacy
  | "DU/2023/572" => .obowiazujacy
  | "DU/2023/641" => .obowiazujacy
  | "DU/2023/775" => .uchylony
  | "DU/2023/803" => .obowiazujacy
  | "DU/2023/825" => .obowiazujacy
  | "DU/2023/877" => .obowiazujacy
  | "DU/2024/17" => .uchylony
  | "DU/2024/18" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2022/2236"⟩, ⟨1, "DU/2023/877"⟩, ⟨2, "DU/2023/1234"⟩, ⟨4, "DU/2022/2236"⟩, ⟨5, "DU/2023/877"⟩, ⟨6, "DU/2023/1234"⟩, ⟨16, "DU/2023/641"⟩, ⟨16, "DU/2023/803"⟩, ⟨16, "DU/2023/1414"⟩, ⟨16, "DU/2023/2029"⟩, ⟨16, "DU/2018/646"⟩, ⟨17, "DU/2022/311"⟩, ⟨17, "DU/2007/905"⟩, ⟨21, "DU/2023/1598"⟩, ⟨21, "DU/2023/1852"⟩, ⟨21, "DU/2004/535"⟩, ⟨33, "DU/2023/1790"⟩, ⟨33, "DU/2013/403"⟩, ⟨42, "DU/2023/1598"⟩, ⟨42, "DU/2023/1723"⟩, ⟨42, "DU/2009/11"⟩, ⟨57, "DU/2023/1693"⟩, ⟨57, "DU/2023/2760"⟩, ⟨57, "DU/2022/1967"⟩, ⟨61, "DU/2021/679"⟩, ⟨61, "DU/1997/43"⟩, ⟨62, "DU/2023/572"⟩, ⟨62, "DU/2023/1463"⟩, ⟨62, "DU/2023/1688"⟩, ⟨62, "DU/1990/95"⟩, ⟨64, "DU/2009/11"⟩, ⟨65, "DU/2023/1859"⟩, ⟨65, "DU/2022/835"⟩, ⟨69, "DU/2023/1720"⟩, ⟨69, "DU/2019/2019"⟩, ⟨75, "DU/2019/2019"⟩, ⟨78, "DU/1997/553"⟩, ⟨79, "DU/2024/18"⟩, ⟨79, "DU/2000/1037"⟩, ⟨81, "DU/2022/1692"⟩, ⟨100, "DU/1997/553"⟩, ⟨102, "DU/2002/1204"⟩, ⟨104, "DU/2023/1234"⟩, ⟨105, "DU/2023/1234"⟩, ⟨107, "DU/2022/1692"⟩, ⟨108, "DU/2022/1692"⟩, ⟨108, "DU/2008/1459"⟩, ⟨109, "DU/2023/497"⟩, ⟨109, "DU/2023/1394"⟩, ⟨109, "DU/2010/1427"⟩, ⟨110, "DU/2019/1818"⟩, ⟨112, "DU/2022/1692"⟩, ⟨116, "DU/1997/553"⟩, ⟨121, "DU/2022/1692"⟩, ⟨122, "DU/2022/1692"⟩, ⟨123, "DU/2022/1692"⟩, ⟨123, "DU/2008/1459"⟩, ⟨124, "DU/2022/1692"⟩, ⟨126, "DU/2019/1818"⟩, ⟨150, "DU/2023/295"⟩, ⟨150, "DU/2023/1598"⟩, ⟨150, "DU/1994/591"⟩, ⟨157, "DU/1992/86"⟩, ⟨157, "DU/1991/350"⟩, ⟨177, "DU/1997/553"⟩, ⟨190, "DU/2023/825"⟩, ⟨190, "DU/2023/1723"⟩, ⟨190, "DU/2023/1843"⟩, ⟨190, "DU/2023/1860"⟩, ⟨190, "DU/2003/535"⟩, ⟨192, "DU/2023/1723"⟩, ⟨192, "DU/2023/1843"⟩, ⟨192, "DU/2017/1089"⟩, ⟨196, "DU/1992/86"⟩, ⟨207, "DU/2023/803"⟩, ⟨207, "DU/1960/168"⟩, ⟨209, "DU/2020/568"⟩, ⟨218, "DU/1992/86"⟩, ⟨223, "DU/2007/905"⟩, ⟨226, "DU/2009/11"⟩, ⟨233, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨16, "DU/2023/221"⟩, ⟨21, "DU/2023/1570"⟩, ⟨42, "DU/2023/1542"⟩, ⟨57, "DU/2023/1772"⟩, ⟨62, "DU/2023/40"⟩, ⟨65, "DU/2023/1497"⟩, ⟨69, "DU/2023/1605"⟩, ⟨78, "DU/2024/17"⟩, ⟨81, "DU/2023/1630"⟩, ⟨102, "DU/2020/344"⟩, ⟨108, "DU/2023/2496"⟩, ⟨109, "DU/2022/1191"⟩, ⟨109, "DU/2023/1941"⟩, ⟨150, "DU/2023/120"⟩, ⟨157, "DU/2023/2805"⟩, ⟨157, "DU/2022/2647"⟩, ⟨190, "DU/2022/1520"⟩, ⟨192, "DU/2023/1015"⟩, ⟨207, "DU/2023/775"⟩, ⟨233, "DU/2023/1270"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_2236
