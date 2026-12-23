import PlLaw.Ext

/-! DU/2014/1662: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_1662
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1989/195" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/398" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/883" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/1450" => .uchylony
  | "DU/2001/44" => .obowiazujacy
  | "DU/2001/609" => .uchylony
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1007" => .obowiazujacy
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2003/1590" => .uchylony
  | "DU/2003/2221" => .obowiazujacy
  | "DU/2003/2275" => .uchylony
  | "DU/2004/535" => .obowiazujacy
  | "DU/2004/622" => .obowiazujacy
  | "DU/2004/94" => .uchylony
  | "DU/2005/1495" => .uchylony
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2006/1411" => .obowiazujacy
  | "DU/2006/1775" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2009/1323" => .uchylony
  | "DU/2009/710" => .uchylony
  | "DU/2010/679" => .uchylony
  | "DU/2010/914" => .uchylony
  | "DU/2011/1054" => .uchylony
  | "DU/2011/715" => .obowiazujacy
  | "DU/2011/868" => .uchylony
  | "DU/2011/981" => .obowiazujacy
  | "DU/2012/1059" => .uchylony
  | "DU/2012/1329" => .uchylony
  | "DU/2012/243" => .obowiazujacy
  | "DU/2012/361" => .uchylony
  | "DU/2012/591" => .uchylony
  | "DU/2012/657" => .uchylony
  | "DU/2012/749" => .uchylony
  | "DU/2013/1149" => .obowiazujacy
  | "DU/2013/1155" => .uchylony
  | "DU/2013/1232" => .uchylony
  | "DU/2013/1404" => .uchylony
  | "DU/2013/1442" => .uchylony
  | "DU/2013/2" => .obowiazujacy
  | "DU/2013/262" => .uchylony
  | "DU/2013/727" => .uchylony
  | "DU/2014/1146" => .obowiazujacy
  | "DU/2014/1161" => .obowiazujacy
  | "DU/2014/1182" => .uchylony
  | "DU/2014/1322" => .obowiazujacy
  | "DU/2014/1497" => .uchylony
  | "DU/2014/1502" => .uchylony
  | "DU/2014/1559" => .obowiazujacy
  | "DU/2014/1585" => .obowiazujacy
  | "DU/2014/1645" => .uchylony
  | "DU/2014/424" => .uchylony
  | "DU/2014/598" => .obowiazujacy
  | "DU/2014/613" => .uchylony
  | "DU/2014/621" => .uchylony
  | "DU/2014/669" => .uchylony
  | "DU/2014/752" => .uchylony
  | "DU/2014/768" => .obowiazujacy
  | "DU/2014/782" => .uchylony
  | "DU/2014/822" => .obowiazujacy
  | "DU/2014/851" => .uchylony
  | "DU/2014/907" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1974/141"⟩, ⟨6, "DU/1989/195"⟩, ⟨7, "DU/1991/350"⟩, ⟨17, "DU/1992/86"⟩, ⟨21, "DU/1994/398"⟩, ⟨24, "DU/2013/2"⟩, ⟨24, "DU/2014/1161"⟩, ⟨24, "DU/1995/439"⟩, ⟨25, "DU/1997/348"⟩, ⟨26, "DU/2013/198"⟩, ⟨26, "DU/2014/84"⟩, ⟨26, "DU/1997/484"⟩, ⟨45, "DU/1998/887"⟩, ⟨53, "DU/2014/1146"⟩, ⟨53, "DU/2001/44"⟩, ⟨54, "DU/2001/627"⟩, ⟨69, "DU/2001/1198"⟩, ⟨80, "DU/2002/1007"⟩, ⟨81, "DU/2002/1360"⟩, ⟨88, "DU/2014/822"⟩, ⟨112, "DU/2012/243"⟩, ⟨112, "DU/2012/1258"⟩, ⟨112, "DU/2003/2221"⟩, ⟨119, "DU/2004/535"⟩, ⟨122, "DU/2013/1149"⟩, ⟨122, "DU/2014/768"⟩, ⟨122, "DU/2004/622"⟩, ⟨125, "DU/2014/1322"⟩, ⟨126, "DU/2006/1225"⟩, ⟨127, "DU/2006/1411"⟩, ⟨127, "DU/2006/1775"⟩, ⟨128, "DU/2014/1559"⟩, ⟨128, "DU/2009/11"⟩, ⟨165, "DU/2014/1585"⟩, ⟨165, "DU/2011/715"⟩, ⟨168, "DU/2011/981"⟩, ⟨174, "DU/2014/598"⟩, ⟨188, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2014/1502"⟩, ⟨6, "DU/2009/710"⟩, ⟨7, "DU/2012/361"⟩, ⟨17, "DU/2014/851"⟩, ⟨21, "DU/2001/609"⟩, ⟨24, "DU/2012/591"⟩, ⟨25, "DU/2012/1059"⟩, ⟨26, "DU/2012/657"⟩, ⟨33, "DU/2014/1182"⟩, ⟨33, "DU/1997/883"⟩, ⟨45, "DU/2013/1442"⟩, ⟨53, "DU/2014/669"⟩, ⟨54, "DU/2013/1232"⟩, ⟨69, "DU/2014/782"⟩, ⟨70, "DU/2013/262"⟩, ⟨70, "DU/2001/1450"⟩, ⟨80, "DU/2012/1329"⟩, ⟨81, "DU/2014/1645"⟩, ⟨84, "DU/2014/424"⟩, ⟨84, "DU/2003/1590"⟩, ⟨85, "DU/2003/2275"⟩, ⟨88, "DU/2014/621"⟩, ⟨88, "DU/2014/907"⟩, ⟨88, "DU/2004/94"⟩, ⟨112, "DU/2011/868"⟩, ⟨119, "DU/2011/1054"⟩, ⟨122, "DU/2013/727"⟩, ⟨125, "DU/2013/1155"⟩, ⟨125, "DU/2005/1495"⟩, ⟨126, "DU/2010/914"⟩, ⟨128, "DU/2014/752"⟩, ⟨156, "DU/2013/1404"⟩, ⟨156, "DU/2009/1323"⟩, ⟨162, "DU/2010/679"⟩, ⟨165, "DU/2014/1497"⟩, ⟨168, "DU/2014/613"⟩, ⟨188, "DU/2012/749"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_1662
