import PlLaw.Ext

/-! DU/2011/112: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_112
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1984/24" => .obowiazujacy
  | "DU/1989/104" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/408" => .uchylony
  | "DU/1993/34" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/604" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/883" => .uchylony
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/1591" => .uchylony
  | "DU/2001/855" => .uchylony
  | "DU/2001/857" => .uchylony
  | "DU/2001/953" => .uchylony
  | "DU/2002/1674" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2002/2052" => .uchylony
  | "DU/2002/926" => .uchylony
  | "DU/2003/873" => .obowiazujacy
  | "DU/2003/874" => .obowiazujacy
  | "DU/2004/1055" => .obowiazujacy
  | "DU/2004/2407" => .obowiazujacy
  | "DU/2004/2531" => .uchylony
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/1314" => .obowiazujacy
  | "DU/2005/1954" => .uchylony
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2007/425" => .uchylony
  | "DU/2007/766" => .obowiazujacy
  | "DU/2007/89" => .uchylony
  | "DU/2009/1223" => .uchylony
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1241" => .obowiazujacy
  | "DU/2009/1316" => .obowiazujacy
  | "DU/2009/1362" => .uchylony
  | "DU/2010/1407" => .uchylony
  | "DU/2010/1536" => .uchylony
  | "DU/2010/278" => .uchylony
  | "DU/2011/112" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2011/112"⟩, ⟨22, "DU/2004/593"⟩, ⟨57, "DU/2006/1592"⟩, ⟨92, "DU/2001/1198"⟩, ⟨316, "DU/1997/776"⟩, ⟨592, "DU/1984/24"⟩, ⟨601, "DU/1984/24"⟩, ⟨604, "DU/1984/24"⟩, ⟨628, "DU/1993/34"⟩, ⟨630, "DU/1993/34"⟩, ⟨649, "DU/2009/1240"⟩, ⟨662, "DU/2009/1241"⟩, ⟨662, "DU/2009/1316"⟩, ⟨662, "DU/1994/591"⟩, ⟨683, "DU/1997/604"⟩, ⟨697, "DU/2002/1679"⟩, ⟨697, "DU/2004/2407"⟩, ⟨697, "DU/2005/1314"⟩, ⟨705, "DU/1984/24"⟩, ⟨721, "DU/2002/1679"⟩, ⟨732, "DU/1997/604"⟩, ⟨746, "DU/2001/1198"⟩, ⟨778, "DU/1997/604"⟩, ⟨779, "DU/1997/604"⟩, ⟨784, "DU/1997/604"⟩, ⟨785, "DU/1997/604"⟩, ⟨796, "DU/1966/151"⟩, ⟨804, "DU/1997/604"⟩, ⟨811, "DU/1997/604"⟩, ⟨831, "DU/2002/1674"⟩, ⟨894, "DU/2003/873"⟩, ⟨1098, "DU/1982/214"⟩, ⟨1223, "DU/2006/1592"⟩, ⟨1254, "DU/2006/1592"⟩, ⟨1600, "DU/2006/1592"⟩, ⟨1639, "DU/2006/1592"⟩, ⟨2036, "DU/2003/874"⟩, ⟨2036, "DU/2004/1055"⟩, ⟨2036, "DU/2007/766"⟩, ⟨2036, "DU/1989/104"⟩, ⟨2153, "DU/2006/1592"⟩, ⟨2185, "DU/2006/1592"⟩, ⟨2371, "DU/2006/1592"⟩, ⟨2440, "DU/1990/95"⟩, ⟨2466, "DU/1984/24"⟩, ⟨2514, "DU/2011/112"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨21, "DU/2007/89"⟩, ⟨21, "DU/1991/408"⟩, ⟨22, "DU/2009/1362"⟩, ⟨57, "DU/2007/425"⟩, ⟨316, "DU/2010/1407"⟩, ⟨628, "DU/2004/2531"⟩, ⟨662, "DU/2009/1223"⟩, ⟨662, "DU/2010/278"⟩, ⟨683, "DU/2001/857"⟩, ⟨745, "DU/2002/926"⟩, ⟨745, "DU/1997/883"⟩, ⟨796, "DU/2005/1954"⟩, ⟨894, "DU/2010/1536"⟩, ⟨1098, "DU/2001/953"⟩, ⟨1346, "DU/2002/2052"⟩, ⟨2036, "DU/2001/855"⟩, ⟨2440, "DU/2001/1591"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_112
