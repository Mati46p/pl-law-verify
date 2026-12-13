import PlLaw.Ext

/-! DU/2018/398: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_398
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1967/220" => .uchylony
  | "DU/1983/173" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/91" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1996/42" => .obowiazujacy
  | "DU/1996/703" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/580" => .obowiazujacy
  | "DU/2001/679" => .uchylony
  | "DU/2002/1007" => .obowiazujacy
  | "DU/2002/110" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/1807" => .uchylony
  | "DU/2005/1365" => .uchylony
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2005/551" => .obowiazujacy
  | "DU/2006/1077" => .obowiazujacy
  | "DU/2006/1121" => .obowiazujacy
  | "DU/2007/850" => .obowiazujacy
  | "DU/2014/125" => .uchylony
  | "DU/2014/776" => .uchylony
  | "DU/2015/1274" => .obowiazujacy
  | "DU/2015/2142" => .uchylony
  | "DU/2015/978" => .obowiazujacy
  | "DU/2016/1256" => .uchylony
  | "DU/2016/7" => .uchylony
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2017/1132" => .obowiazujacy
  | "DU/2017/1133" => .obowiazujacy
  | "DU/2017/1201" => .uchylony
  | "DU/2017/1277" => .uchylony
  | "DU/2017/1278" => .uchylony
  | "DU/2017/1343" => .obowiazujacy
  | "DU/2017/1430" => .uchylony
  | "DU/2017/1452" => .obowiazujacy
  | "DU/2017/1475" => .obowiazujacy
  | "DU/2017/1508" => .uchylony
  | "DU/2017/1545" => .uchylony
  | "DU/2017/1557" => .obowiazujacy
  | "DU/2017/1577" => .uchylony
  | "DU/2017/1778" => .uchylony
  | "DU/2017/1910" => .uchylony
  | "DU/2017/1954" => .obowiazujacy
  | "DU/2017/201" => .uchylony
  | "DU/2017/2168" => .uchylony
  | "DU/2017/2175" => .obowiazujacy
  | "DU/2017/2183" => .uchylony
  | "DU/2017/2201" => .obowiazujacy
  | "DU/2017/2217" => .obowiazujacy
  | "DU/2017/2290" => .obowiazujacy
  | "DU/2017/2291" => .uchylony
  | "DU/2017/2343" => .uchylony
  | "DU/2017/2344" => .uchylony
  | "DU/2017/2361" => .obowiazujacy
  | "DU/2017/2486" => .obowiazujacy
  | "DU/2017/2491" => .obowiazujacy
  | "DU/2017/2494" => .obowiazujacy
  | "DU/2017/283" => .uchylony
  | "DU/2017/290" => .uchylony
  | "DU/2017/459" => .uchylony
  | "DU/2017/556" => .uchylony
  | "DU/2017/678" => .uchylony
  | "DU/2017/700" => .uchylony
  | "DU/2017/933" => .obowiazujacy
  | "DU/2018/106" => .obowiazujacy
  | "DU/2018/107" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/149" => .obowiazujacy
  | "DU/2018/155" => .uchylony
  | "DU/2018/200" => .uchylony
  | "DU/2018/217" => .uchylony
  | "DU/2018/300" => .uchylony
  | "DU/2018/317" => .obowiazujacy
  | "DU/2018/357" => .obowiazujacy
  | "DU/2018/395" => .uchylony
  | "DU/2018/5" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2017/1089"⟩, ⟨0, "DU/2017/1133"⟩, ⟨0, "DU/1997/769"⟩, ⟨62, "DU/2017/933"⟩, ⟨62, "DU/2017/1132"⟩, ⟨62, "DU/1964/93"⟩, ⟨66, "DU/2017/2491"⟩, ⟨66, "DU/2018/5"⟩, ⟨66, "DU/2018/138"⟩, ⟨66, "DU/1964/296"⟩, ⟨102, "DU/2017/1475"⟩, ⟨102, "DU/2017/1954"⟩, ⟨102, "DU/2017/2491"⟩, ⟨102, "DU/2018/138"⟩, ⟨102, "DU/1966/151"⟩, ⟨103, "DU/2017/2217"⟩, ⟨103, "DU/2018/138"⟩, ⟨106, "DU/2018/357"⟩, ⟨106, "DU/1983/173"⟩, ⟨107, "DU/1991/91"⟩, ⟨112, "DU/2017/2494"⟩, ⟨112, "DU/2018/106"⟩, ⟨112, "DU/2018/138"⟩, ⟨112, "DU/2018/317"⟩, ⟨112, "DU/1991/350"⟩, ⟨115, "DU/2017/2175"⟩, ⟨115, "DU/2017/2201"⟩, ⟨115, "DU/2017/2369"⟩, ⟨115, "DU/2018/317"⟩, ⟨115, "DU/1992/86"⟩, ⟨116, "DU/1994/591"⟩, ⟨123, "DU/1996/42"⟩, ⟨124, "DU/1996/703"⟩, ⟨130, "DU/2017/1343"⟩, ⟨130, "DU/2017/1452"⟩, ⟨131, "DU/1997/926"⟩, ⟨132, "DU/2018/106"⟩, ⟨132, "DU/2018/138"⟩, ⟨132, "DU/2018/357"⟩, ⟨132, "DU/1998/887"⟩, ⟨133, "DU/2017/1475"⟩, ⟨133, "DU/2018/106"⟩, ⟨133, "DU/2018/138"⟩, ⟨133, "DU/2000/580"⟩, ⟨136, "DU/2000/1037"⟩, ⟨148, "DU/2018/138"⟩, ⟨151, "DU/2018/138"⟩, ⟨151, "DU/2002/110"⟩, ⟨152, "DU/2018/138"⟩, ⟨152, "DU/2002/1007"⟩, ⟨157, "DU/2017/2491"⟩, ⟨157, "DU/2003/535"⟩, ⟨168, "DU/2017/2290"⟩, ⟨168, "DU/2017/2486"⟩, ⟨168, "DU/2018/107"⟩, ⟨173, "DU/2005/551"⟩, ⟨174, "DU/2017/2201"⟩, ⟨174, "DU/2018/138"⟩, ⟨177, "DU/2005/1398"⟩, ⟨178, "DU/2017/1557"⟩, ⟨178, "DU/2006/1121"⟩, ⟨181, "DU/2006/1077"⟩, ⟨182, "DU/2007/850"⟩, ⟨185, "DU/2018/149"⟩, ⟨185, "DU/2015/978"⟩, ⟨191, "DU/2017/2361"⟩, ⟨191, "DU/2015/1274"⟩, ⟨192, "DU/2017/1089"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/700"⟩, ⟨62, "DU/2017/459"⟩, ⟨66, "DU/2018/155"⟩, ⟨102, "DU/2017/1201"⟩, ⟨103, "DU/2017/1430"⟩, ⟨103, "DU/1967/220"⟩, ⟨106, "DU/2018/217"⟩, ⟨107, "DU/2017/2291"⟩, ⟨112, "DU/2018/200"⟩, ⟨115, "DU/2017/2343"⟩, ⟨116, "DU/2018/395"⟩, ⟨123, "DU/2014/125"⟩, ⟨124, "DU/2017/1278"⟩, ⟨130, "DU/2017/1277"⟩, ⟨130, "DU/2017/1910"⟩, ⟨130, "DU/1997/882"⟩, ⟨131, "DU/2017/201"⟩, ⟨132, "DU/2017/1778"⟩, ⟨133, "DU/2017/678"⟩, ⟨136, "DU/2017/1577"⟩, ⟨148, "DU/2017/290"⟩, ⟨148, "DU/2001/679"⟩, ⟨151, "DU/2017/556"⟩, ⟨152, "DU/2017/283"⟩, ⟨157, "DU/2017/2344"⟩, ⟨168, "DU/2017/2168"⟩, ⟨168, "DU/2004/1807"⟩, ⟨173, "DU/2015/2142"⟩, ⟨174, "DU/2017/2183"⟩, ⟨174, "DU/2005/1365"⟩, ⟨177, "DU/2018/300"⟩, ⟨178, "DU/2016/1256"⟩, ⟨181, "DU/2016/7"⟩, ⟨182, "DU/2014/776"⟩, ⟨185, "DU/2017/1508"⟩, ⟨191, "DU/2017/1545"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_398
