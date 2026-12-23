import PlLaw.Ext

/-! DU/2008/1570: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2008_1570
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1981/101" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/593" => .obowiazujacy
  | "DU/1997/681" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/1384" => .uchylony
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2006/710" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2017/1473" => .obowiazujacy
  | "DU/2017/2217" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2020/1493" => .obowiazujacy
  | "DU/2020/1875" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2021/255" => .obowiazujacy
  | "DU/2021/97" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨15, "DU/2010/618"⟩, ⟨19, "DU/2001/1381"⟩, ⟨24, "DU/2016/542"⟩, ⟨28, "DU/1997/681"⟩, ⟨34, "DU/2004/2135"⟩, ⟨35, "DU/2004/2135"⟩, ⟨36, "DU/2004/2135"⟩, ⟨81, "DU/2009/417"⟩, ⟨97, "DU/2017/2217"⟩, ⟨97, "DU/1997/593"⟩, ⟨102, "DU/2016/542"⟩, ⟨200, "DU/1997/593"⟩, ⟨222, "DU/2009/417"⟩, ⟨251, "DU/2001/1381"⟩, ⟨287, "DU/2009/1240"⟩, ⟨300, "DU/2001/1381"⟩, ⟨319, "DU/2001/1381"⟩, ⟨325, "DU/1960/168"⟩, ⟨336, "DU/2001/1381"⟩, ⟨371, "DU/2011/657"⟩, ⟨404, "DU/2020/1875"⟩, ⟨430, "DU/2001/1381"⟩, ⟨441, "DU/2021/97"⟩, ⟨445, "DU/2001/1381"⟩, ⟨493, "DU/2009/417"⟩, ⟨495, "DU/2011/657"⟩, ⟨498, "DU/2009/417"⟩, ⟨568, "DU/2009/417"⟩, ⟨600, "DU/2009/417"⟩, ⟨628, "DU/2016/542"⟩, ⟨659, "DU/2011/657"⟩, ⟨660, "DU/2011/657"⟩, ⟨789, "DU/2004/2135"⟩, ⟨812, "DU/2006/1410"⟩, ⟨813, "DU/2018/1668"⟩, ⟨879, "DU/1971/114"⟩, ⟨883, "DU/2004/2135"⟩, ⟨884, "DU/2009/1240"⟩, ⟨885, "DU/2020/374"⟩, ⟨885, "DU/1994/414"⟩, ⟨885, "DU/2003/717"⟩, ⟨885, "DU/2003/1568"⟩, ⟨885, "DU/2011/654"⟩, ⟨891, "DU/1994/414"⟩, ⟨905, "DU/2021/255"⟩, ⟨909, "DU/2001/1381"⟩, ⟨933, "DU/1981/101"⟩, ⟨935, "DU/1998/1118"⟩, ⟨966, "DU/1990/179"⟩, ⟨966, "DU/1990/462"⟩, ⟨966, "DU/1991/400"⟩, ⟨966, "DU/2010/523"⟩, ⟨966, "DU/2018/138"⟩, ⟨966, "DU/2022/655"⟩, ⟨966, "DU/2006/710"⟩, ⟨969, "DU/1974/141"⟩, ⟨975, "DU/2006/1410"⟩, ⟨979, "DU/2006/1410"⟩, ⟨984, "DU/2011/654"⟩, ⟨984, "DU/2017/1473"⟩, ⟨986, "DU/2020/1493"⟩, ⟨986, "DU/2020/374"⟩, ⟨993, "DU/2011/654"⟩, ⟨993, "DU/1960/168"⟩, ⟨1004, "DU/1974/141"⟩, ⟨1010, "DU/2006/1410"⟩, ⟨1031, "DU/1997/926"⟩, ⟨1041, "DU/2009/417"⟩, ⟨1043, "DU/2009/417"⟩, ⟨1049, "DU/2001/1148"⟩, ⟨1050, "DU/1971/114"⟩, ⟨1061, "DU/2016/542"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1068, "DU/2001/1384"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2008_1570
