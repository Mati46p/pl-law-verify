import PlLaw.Ext

/-! DU/2010/857: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_857
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1967/220" => .uchylony
  | "DU/1980/18" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1989/104" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1994/83" => .obowiazujacy
  | "DU/1996/113" => .uchylony
  | "DU/1997/43" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/738" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/549" => .obowiazujacy
  | "DU/2000/1156" => .uchylony
  | "DU/2000/654" => .uchylony
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/1545" => .obowiazujacy
  | "DU/2001/298" => .uchylony
  | "DU/2001/43" => .obowiazujacy
  | "DU/2001/855" => .uchylony
  | "DU/2002/1661" => .obowiazujacy
  | "DU/2003/1750" => .uchylony
  | "DU/2003/1966" => .uchylony
  | "DU/2003/873" => .obowiazujacy
  | "DU/2003/874" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1055" => .obowiazujacy
  | "DU/2004/1712" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/2416" => .uchylony
  | "DU/2004/2531" => .uchylony
  | "DU/2004/2572" => .uchylony
  | "DU/2004/525" => .uchylony
  | "DU/2005/1298" => .uchylony
  | "DU/2005/1365" => .uchylony
  | "DU/2005/1997" => .uchylony
  | "DU/2005/2000" => .uchylony
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2006/1600" => .obowiazujacy
  | "DU/2006/631" => .uchylony
  | "DU/2006/693" => .uchylony
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/857" => .uchylony
  | "DU/2007/1219" => .obowiazujacy
  | "DU/2007/1675" => .uchylony
  | "DU/2007/232" => .uchylony
  | "DU/2007/277" => .uchylony
  | "DU/2007/425" => .uchylony
  | "DU/2007/437" => .uchylony
  | "DU/2007/473" => .uchylony
  | "DU/2007/766" => .obowiazujacy
  | "DU/2007/921" => .uchylony
  | "DU/2007/999" => .obowiazujacy
  | "DU/2008/1027" => .uchylony
  | "DU/2008/1056" => .obowiazujacy
  | "DU/2008/271" => .uchylony
  | "DU/2008/415" => .uchylony
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1323" => .uchylony
  | "DU/2009/1375" => .obowiazujacy
  | "DU/2009/1540" => .obowiazujacy
  | "DU/2009/1585" => .uchylony
  | "DU/2009/1689" => .uchylony
  | "DU/2009/1775" => .uchylony
  | "DU/2009/504" => .obowiazujacy
  | "DU/2009/68" => .uchylony
  | "DU/2009/97" => .obowiazujacy
  | "DU/2010/133" => .uchylony
  | "DU/2010/146" => .obowiazujacy
  | "DU/2010/526" => .uchylony
  | "DU/2010/593" => .uchylony
  | "DU/2010/620" => .obowiazujacy
  | "DU/2010/668" => .obowiazujacy
  | "DU/2010/679" => .uchylony
  | "DU/2010/745" => .obowiazujacy
  | "DU/2010/835" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨11, "DU/2003/874"⟩, ⟨11, "DU/2004/1055"⟩, ⟨11, "DU/2007/766"⟩, ⟨11, "DU/1989/104"⟩, ⟨29, "DU/1989/104"⟩, ⟨64, "DU/2006/1600"⟩, ⟨64, "DU/2010/96"⟩, ⟨64, "DU/1980/18"⟩, ⟨65, "DU/1980/18"⟩, ⟨69, "DU/1994/83"⟩, ⟨147, "DU/2009/1240"⟩, ⟨147, "DU/2010/146"⟩, ⟨147, "DU/2010/620"⟩, ⟨147, "DU/2010/835"⟩, ⟨161, "DU/2003/873"⟩, ⟨161, "DU/2009/1240"⟩, ⟨187, "DU/2009/1690"⟩, ⟨187, "DU/2010/668"⟩, ⟨187, "DU/1998/887"⟩, ⟨318, "DU/2001/1381"⟩, ⟨319, "DU/2007/999"⟩, ⟨359, "DU/1982/230"⟩, ⟨366, "DU/1990/179"⟩, ⟨372, "DU/1990/462"⟩, ⟨373, "DU/2009/97"⟩, ⟨373, "DU/1991/400"⟩, ⟨374, "DU/1991/425"⟩, ⟨378, "DU/1992/86"⟩, ⟨385, "DU/1993/34"⟩, ⟨390, "DU/1997/43"⟩, ⟨391, "DU/2009/1375"⟩, ⟨391, "DU/1997/738"⟩, ⟨392, "DU/1997/943"⟩, ⟨395, "DU/1997/553"⟩, ⟨396, "DU/1999/549"⟩, ⟨398, "DU/2001/43"⟩, ⟨404, "DU/2001/1545"⟩, ⟨405, "DU/2002/1661"⟩, ⟨408, "DU/2003/873"⟩, ⟨412, "DU/2010/745"⟩, ⟨416, "DU/2004/2135"⟩, ⟨420, "DU/2006/708"⟩, ⟨421, "DU/2006/1592"⟩, ⟨422, "DU/2008/1056"⟩, ⟨423, "DU/2007/1219"⟩, ⟨435, "DU/2009/504"⟩, ⟨441, "DU/2009/1540"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨11, "DU/2001/855"⟩, ⟨64, "DU/2005/2000"⟩, ⟨64, "DU/2009/1323"⟩, ⟨69, "DU/2006/631"⟩, ⟨187, "DU/2009/1585"⟩, ⟨187, "DU/2008/415"⟩, ⟨187, "DU/2004/1001"⟩, ⟨318, "DU/2008/271"⟩, ⟨358, "DU/2004/2416"⟩, ⟨358, "DU/1967/220"⟩, ⟨359, "DU/2007/473"⟩, ⟨366, "DU/2007/277"⟩, ⟨372, "DU/2005/1997"⟩, ⟨373, "DU/2009/68"⟩, ⟨374, "DU/2004/2572"⟩, ⟨378, "DU/2000/654"⟩, ⟨385, "DU/2004/2531"⟩, ⟨391, "DU/2007/232"⟩, ⟨392, "DU/2007/437"⟩, ⟨396, "DU/2004/525"⟩, ⟨397, "DU/2006/693"⟩, ⟨397, "DU/2000/1156"⟩, ⟨398, "DU/2006/857"⟩, ⟨403, "DU/2004/1712"⟩, ⟨403, "DU/2001/298"⟩, ⟨404, "DU/2009/1689"⟩, ⟨412, "DU/2010/593"⟩, ⟨412, "DU/2010/679"⟩, ⟨412, "DU/2003/1750"⟩, ⟨415, "DU/2010/526"⟩, ⟨415, "DU/2003/1966"⟩, ⟨416, "DU/2008/1027"⟩, ⟨419, "DU/2005/1365"⟩, ⟨421, "DU/2007/425"⟩, ⟨422, "DU/2007/921"⟩, ⟨422, "DU/2009/1775"⟩, ⟨423, "DU/2010/133"⟩, ⟨477, "DU/2007/1675"⟩, ⟨477, "DU/1996/113"⟩, ⟨478, "DU/2005/1298"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_857
