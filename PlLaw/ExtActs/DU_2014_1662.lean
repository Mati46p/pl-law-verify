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
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/117" => .uchylony
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/883" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/1450" => .uchylony
  | "DU/2001/44" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1007" => .obowiazujacy
  | "DU/2002/1178" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2003/1151" => .uchylony
  | "DU/2003/1590" => .uchylony
  | "DU/2003/2221" => .obowiazujacy
  | "DU/2003/2275" => .uchylony
  | "DU/2004/535" => .obowiazujacy
  | "DU/2004/622" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2004/94" => .uchylony
  | "DU/2005/1495" => .uchylony
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2006/1411" => .obowiazujacy
  | "DU/2007/1170" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1323" => .uchylony
  | "DU/2010/679" => .uchylony
  | "DU/2011/715" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2014/598" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1974/141"⟩, ⟨6, "DU/1989/195"⟩, ⟨7, "DU/1991/350"⟩, ⟨15, "DU/1997/602"⟩, ⟨17, "DU/1992/86"⟩, ⟨21, "DU/1994/398"⟩, ⟨22, "DU/1994/591"⟩, ⟨24, "DU/1995/439"⟩, ⟨25, "DU/1997/348"⟩, ⟨26, "DU/1997/484"⟩, ⟨29, "DU/2002/1178"⟩, ⟨32, "DU/1996/561"⟩, ⟨45, "DU/1998/887"⟩, ⟨53, "DU/2001/44"⟩, ⟨54, "DU/2001/627"⟩, ⟨61, "DU/1991/350"⟩, ⟨61, "DU/1992/86"⟩, ⟨69, "DU/2001/1198"⟩, ⟨71, "DU/2002/1204"⟩, ⟨80, "DU/2002/1007"⟩, ⟨81, "DU/2002/1360"⟩, ⟨112, "DU/2003/2221"⟩, ⟨119, "DU/2004/535"⟩, ⟨122, "DU/2004/622"⟩, ⟨124, "DU/1997/939"⟩, ⟨126, "DU/2006/1225"⟩, ⟨127, "DU/2006/1411"⟩, ⟨128, "DU/2009/11"⟩, ⟨131, "DU/2004/622"⟩, ⟨131, "DU/1997/926"⟩, ⟨158, "DU/2004/880"⟩, ⟨159, "DU/2009/1240"⟩, ⟨161, "DU/2007/1170"⟩, ⟨165, "DU/2011/715"⟩, ⟨168, "DU/2011/981"⟩, ⟨174, "DU/2014/598"⟩, ⟨188, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨33, "DU/1997/883"⟩, ⟨70, "DU/2001/1450"⟩, ⟨84, "DU/2003/1590"⟩, ⟨85, "DU/2003/2275"⟩, ⟨88, "DU/2004/94"⟩, ⟨109, "DU/2009/1323"⟩, ⟨120, "DU/1997/117"⟩, ⟨124, "DU/2003/1151"⟩, ⟨125, "DU/2005/1495"⟩, ⟨130, "DU/1997/117"⟩, ⟨156, "DU/2009/1323"⟩, ⟨162, "DU/2010/679"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_1662
