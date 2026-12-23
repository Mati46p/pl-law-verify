import PlLaw.Ext

/-! DU/2018/2215: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_2215
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2003/1153" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/1205" => .obowiazujacy
  | "DU/2004/1207" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2005/1537" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2006/1121" => .obowiazujacy
  | "DU/2007/1379" => .obowiazujacy
  | "DU/2007/589" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/1385" => .obowiazujacy
  | "DU/2013/1291" => .obowiazujacy
  | "DU/2015/1240" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2017/2486" => .obowiazujacy
  | "DU/2017/819" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨21, "DU/1994/591"⟩, ⟨22, "DU/2004/1205"⟩, ⟨28, "DU/2002/1679"⟩, ⟨29, "DU/1995/702"⟩, ⟨36, "DU/2006/1119"⟩, ⟨37, "DU/1964/93"⟩, ⟨39, "DU/1974/141"⟩, ⟨39, "DU/2007/1379"⟩, ⟨40, "DU/1974/141"⟩, ⟨41, "DU/1982/210"⟩, ⟨42, "DU/1964/93"⟩, ⟨44, "DU/1998/887"⟩, ⟨45, "DU/2016/2259"⟩, ⟨46, "DU/1998/887"⟩, ⟨48, "DU/1974/141"⟩, ⟨56, "DU/1998/1118"⟩, ⟨57, "DU/1997/776"⟩, ⟨58, "DU/1997/776"⟩, ⟨61, "DU/2004/1207"⟩, ⟨65, "DU/1995/439"⟩, ⟨66, "DU/1994/591"⟩, ⟨72, "DU/2015/1844"⟩, ⟨73, "DU/2004/1546"⟩, ⟨74, "DU/2005/1538"⟩, ⟨75, "DU/1997/934"⟩, ⟨76, "DU/2017/819"⟩, ⟨78, "DU/1998/887"⟩, ⟨80, "DU/1997/939"⟩, ⟨84, "DU/1998/887"⟩, ⟨109, "DU/2019/2019"⟩, ⟨123, "DU/2004/1207"⟩, ⟨169, "DU/2018/646"⟩, ⟨171, "DU/2004/1207"⟩, ⟨175, "DU/2004/1207"⟩, ⟨184, "DU/2017/2486"⟩, ⟨196, "DU/1974/141"⟩, ⟨247, "DU/1974/141"⟩, ⟨268, "DU/2013/1291"⟩, ⟨269, "DU/2006/1121"⟩, ⟨270, "DU/2011/1385"⟩, ⟨320, "DU/1964/93"⟩, ⟨326, "DU/1964/296"⟩, ⟨350, "DU/1998/887"⟩, ⟨377, "DU/1997/939"⟩, ⟨381, "DU/2005/1539"⟩, ⟨488, "DU/2005/1537"⟩, ⟨488, "DU/2003/1153"⟩, ⟨488, "DU/2006/1119"⟩, ⟨508, "DU/2006/1119"⟩, ⟨508, "DU/2005/1537"⟩, ⟨564, "DU/1960/168"⟩, ⟨603, "DU/1960/168"⟩, ⟨610, "DU/2003/535"⟩, ⟨681, "DU/2007/589"⟩, ⟨686, "DU/1998/887"⟩, ⟨692, "DU/2000/1037"⟩, ⟨720, "DU/1998/887"⟩, ⟨729, "DU/1998/887"⟩, ⟨730, "DU/1998/887"⟩, ⟨867, "DU/1991/350"⟩, ⟨923, "DU/1998/887"⟩, ⟨924, "DU/1998/887"⟩, ⟨942, "DU/2001/1148"⟩, ⟨965, "DU/2004/1207"⟩, ⟨968, "DU/2004/1207"⟩, ⟨994, "DU/2009/1240"⟩, ⟨997, "DU/2015/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨985, "DU/2004/177"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_2215
