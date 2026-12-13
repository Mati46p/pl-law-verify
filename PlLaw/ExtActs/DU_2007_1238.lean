import PlLaw.Ext

/-! DU/2007/1238: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_1238
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1961/320" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1985/49" => .obowiazujacy
  | "DU/1989/158" => .uchylony
  | "DU/1991/179" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1995/243" => .obowiazujacy
  | "DU/1995/713" => .obowiazujacy
  | "DU/1996/404" => .uchylony
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/675" => .uchylony
  | "DU/1997/883" => .uchylony
  | "DU/1999/549" => .obowiazujacy
  | "DU/2000/1156" => .uchylony
  | "DU/2000/654" => .uchylony
  | "DU/2000/959" => .obowiazujacy
  | "DU/2001/1229" => .uchylony
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/1402" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2001/44" => .obowiazujacy
  | "DU/2001/471" => .obowiazujacy
  | "DU/2001/499" => .uchylony
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/636" => .obowiazujacy
  | "DU/2001/761" => .obowiazujacy
  | "DU/2001/84" => .uchylony
  | "DU/2001/954" => .uchylony
  | "DU/2002/1007" => .obowiazujacy
  | "DU/2002/1145" => .obowiazujacy
  | "DU/2002/1671" => .uchylony
  | "DU/2002/556" => .obowiazujacy
  | "DU/2002/655" => .uchylony
  | "DU/2002/926" => .uchylony
  | "DU/2003/108" => .uchylony
  | "DU/2003/1188" => .uchylony
  | "DU/2003/1864" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/2441" => .uchylony
  | "DU/2004/292" => .uchylony
  | "DU/2004/525" => .uchylony
  | "DU/2004/880" => .obowiazujacy
  | "DU/2004/885" => .obowiazujacy
  | "DU/2004/896" => .uchylony
  | "DU/2004/959" => .obowiazujacy
  | "DU/2004/962" => .uchylony
  | "DU/2005/1066" => .uchylony
  | "DU/2005/1087" => .obowiazujacy
  | "DU/2005/1184" => .obowiazujacy
  | "DU/2005/1365" => .uchylony
  | "DU/2005/1462" => .obowiazujacy
  | "DU/2005/1577" => .uchylony
  | "DU/2005/1943" => .uchylony
  | "DU/2005/2019" => .uchylony
  | "DU/2005/551" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2005/908" => .uchylony
  | "DU/2005/954" => .obowiazujacy
  | "DU/2006/1077" => .obowiazujacy
  | "DU/2006/1217" => .uchylony
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2006/1541" => .obowiazujacy
  | "DU/2006/1600" => .obowiazujacy
  | "DU/2006/1834" => .obowiazujacy
  | "DU/2006/674" => .uchylony
  | "DU/2006/692" => .uchylony
  | "DU/2006/693" => .uchylony
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/711" => .obowiazujacy
  | "DU/2006/851" => .uchylony
  | "DU/2006/857" => .uchylony
  | "DU/2006/902" => .uchylony
  | "DU/2007/450" => .uchylony
  | "DU/2007/473" => .uchylony
  | "DU/2007/493" => .obowiazujacy
  | "DU/2007/594" => .uchylony
  | "DU/2007/662" => .obowiazujacy
  | "DU/2007/732" => .obowiazujacy
  | "DU/2007/793" => .obowiazujacy
  | "DU/2007/874" => .uchylony
  | "DU/2007/94" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1961/320"⟩, ⟨9, "DU/1982/19"⟩, ⟨10, "DU/2007/793"⟩, ⟨10, "DU/1982/230"⟩, ⟨11, "DU/1985/49"⟩, ⟨16, "DU/2004/885"⟩, ⟨16, "DU/1991/179"⟩, ⟨22, "DU/1992/86"⟩, ⟨26, "DU/1995/243"⟩, ⟨47, "DU/2005/1462"⟩, ⟨47, "DU/2006/1600"⟩, ⟨47, "DU/1995/713"⟩, ⟨48, "DU/1997/152"⟩, ⟨67, "DU/1997/602"⟩, ⟨82, "DU/2004/959"⟩, ⟨82, "DU/2006/708"⟩, ⟨82, "DU/2006/711"⟩, ⟨82, "DU/1999/549"⟩, ⟨99, "DU/2000/959"⟩, ⟨100, "DU/2007/732"⟩, ⟨109, "DU/2007/846"⟩, ⟨109, "DU/2001/43"⟩, ⟨122, "DU/2006/1225"⟩, ⟨122, "DU/2006/1541"⟩, ⟨122, "DU/2001/44"⟩, ⟨152, "DU/2001/471"⟩, ⟨152, "DU/2002/1145"⟩, ⟨159, "DU/2001/627"⟩, ⟨160, "DU/2001/636"⟩, ⟨161, "DU/2001/761"⟩, ⟨161, "DU/2004/959"⟩, ⟨161, "DU/2005/565"⟩, ⟨172, "DU/2001/1402"⟩, ⟨172, "DU/2004/959"⟩, ⟨172, "DU/2007/662"⟩, ⟨173, "DU/2001/1371"⟩, ⟨181, "DU/2002/556"⟩, ⟨181, "DU/2004/959"⟩, ⟨181, "DU/2005/551"⟩, ⟨181, "DU/2006/1077"⟩, ⟨184, "DU/2003/1864"⟩, ⟨184, "DU/2004/959"⟩, ⟨190, "DU/2002/1007"⟩, ⟨199, "DU/2003/789"⟩, ⟨227, "DU/2005/1184"⟩, ⟨227, "DU/2006/1834"⟩, ⟨236, "DU/2004/880"⟩, ⟨236, "DU/2005/954"⟩, ⟨236, "DU/2005/1087"⟩, ⟨236, "DU/2007/493"⟩, ⟨241, "DU/2005/565"⟩, ⟨258, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨9, "DU/2006/674"⟩, ⟨10, "DU/2007/473"⟩, ⟨11, "DU/2006/851"⟩, ⟨15, "DU/1989/158"⟩, ⟨16, "DU/2003/108"⟩, ⟨22, "DU/2000/654"⟩, ⟨26, "DU/2006/692"⟩, ⟨47, "DU/2005/1066"⟩, ⟨48, "DU/2005/1943"⟩, ⟨67, "DU/2005/908"⟩, ⟨80, "DU/1997/675"⟩, ⟨81, "DU/2002/926"⟩, ⟨81, "DU/1997/883"⟩, ⟨82, "DU/2004/525"⟩, ⟨99, "DU/2007/450"⟩, ⟨100, "DU/2006/693"⟩, ⟨100, "DU/2000/1156"⟩, ⟨109, "DU/2006/857"⟩, ⟨122, "DU/2005/1577"⟩, ⟨122, "DU/2006/1217"⟩, ⟨138, "DU/2001/84"⟩, ⟨152, "DU/2004/292"⟩, ⟨153, "DU/2001/499"⟩, ⟨154, "DU/2001/954"⟩, ⟨159, "DU/2006/902"⟩, ⟨160, "DU/2004/2441"⟩, ⟨168, "DU/2005/2019"⟩, ⟨168, "DU/2001/1229"⟩, ⟨173, "DU/2007/874"⟩, ⟨184, "DU/2002/655"⟩, ⟨193, "DU/2002/1671"⟩, ⟨199, "DU/2007/94"⟩, ⟨217, "DU/2003/1188"⟩, ⟨227, "DU/2004/962"⟩, ⟨241, "DU/2004/896"⟩, ⟨244, "DU/2005/1365"⟩, ⟨262, "DU/2007/594"⟩, ⟨262, "DU/1996/404"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_1238
