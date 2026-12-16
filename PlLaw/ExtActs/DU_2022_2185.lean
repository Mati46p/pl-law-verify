import PlLaw.Ext

/-! DU/2022/2185: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_2185
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1968/65" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/147" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1984/97" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1995/713" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/884" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2001/44" => .obowiazujacy
  | "DU/2001/508" => .obowiazujacy
  | "DU/2001/509" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/1111" => .obowiazujacy
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2010/857" => .obowiazujacy
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2011/529" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2012/161" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2013/455" => .obowiazujacy
  | "DU/2015/1569" => .obowiazujacy
  | "DU/2015/222" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2017/2361" => .obowiazujacy
  | "DU/2018/1293" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2019/1572" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2022/1967" => .obowiazujacy
  | "DU/2022/583" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1960/168"⟩, ⟨1, "DU/1968/65"⟩, ⟨2, "DU/1982/147"⟩, ⟨3, "DU/1982/230"⟩, ⟨7, "DU/1984/97"⟩, ⟨11, "DU/1985/60"⟩, ⟨14, "DU/1989/163"⟩, ⟨18, "DU/1991/131"⟩, ⟨21, "DU/1995/713"⟩, ⟨28, "DU/1997/770"⟩, ⟨31, "DU/1997/741"⟩, ⟨36, "DU/1997/884"⟩, ⟨40, "DU/1998/887"⟩, ⟨43, "DU/2001/508"⟩, ⟨48, "DU/2000/1158"⟩, ⟨51, "DU/2001/44"⟩, ⟨52, "DU/2001/509"⟩, ⟨53, "DU/2002/676"⟩, ⟨54, "DU/2002/1112"⟩, ⟨57, "DU/2003/717"⟩, ⟨58, "DU/2004/880"⟩, ⟨63, "DU/2004/1546"⟩, ⟨82, "DU/2005/1111"⟩, ⟨85, "DU/2005/1399"⟩, ⟨88, "DU/2005/1538"⟩, ⟨104, "DU/2006/1119"⟩, ⟨107, "DU/2007/590"⟩, ⟨110, "DU/2008/1227"⟩, ⟨113, "DU/2012/161"⟩, ⟨116, "DU/2010/857"⟩, ⟨119, "DU/2011/529"⟩, ⟨120, "DU/2011/981"⟩, ⟨123, "DU/2011/1368"⟩, ⟨124, "DU/1960/168"⟩, ⟨127, "DU/2013/455"⟩, ⟨128, "DU/2013/1650"⟩, ⟨129, "DU/2015/222"⟩, ⟨132, "DU/2015/1569"⟩, ⟨135, "DU/2017/1566"⟩, ⟨174, "DU/2017/2361"⟩, ⟨177, "DU/2018/723"⟩, ⟨178, "DU/2018/1293"⟩, ⟨181, "DU/2018/1668"⟩, ⟨186, "DU/2019/1572"⟩, ⟨209, "DU/2019/2019"⟩, ⟨214, "DU/2020/374"⟩, ⟨221, "DU/2022/583"⟩, ⟨222, "DU/2022/1967"⟩, ⟨286, "DU/1974/141"⟩, ⟨287, "DU/2008/1505"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_2185
