import PlLaw.Ext

/-! DU/2009/11: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_11
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1969/242" => .obowiazujacy
  | "DU/1984/76" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1997/117" => .uchylony
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/61" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2000/176" => .uchylony
  | "DU/2000/494" => .obowiazujacy
  | "DU/2000/654" => .uchylony
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/353" => .obowiazujacy
  | "DU/2002/1362" => .uchylony
  | "DU/2002/665" => .uchylony
  | "DU/2003/1151" => .uchylony
  | "DU/2004/1807" => .uchylony
  | "DU/2004/1808" => .uchylony
  | "DU/2004/257" => .uchylony
  | "DU/2004/2571" => .uchylony
  | "DU/2004/2681" => .uchylony
  | "DU/2004/292" => .uchylony
  | "DU/2004/535" => .obowiazujacy
  | "DU/2004/623" => .obowiazujacy
  | "DU/2005/1019" => .uchylony
  | "DU/2005/1341" => .uchylony
  | "DU/2005/1954" => .uchylony
  | "DU/2005/60" => .uchylony
  | "DU/2005/908" => .uchylony
  | "DU/2006/1199" => .obowiazujacy
  | "DU/2006/1539" => .obowiazujacy
  | "DU/2006/625" => .uchylony
  | "DU/2007/1095" => .uchylony
  | "DU/2007/217" => .uchylony
  | "DU/2007/343" => .obowiazujacy
  | "DU/2007/666" => .obowiazujacy
  | "DU/2007/765" => .uchylony
  | "DU/2008/1056" => .obowiazujacy
  | "DU/2008/1368" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2008/271" => .uchylony
  | "DU/2008/745" => .obowiazujacy
  | "DU/2008/75" => .obowiazujacy
  | "DU/2008/915" => .obowiazujacy
  | "DU/2008/976" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨31, "DU/1997/348"⟩, ⟨31, "DU/2000/1099"⟩, ⟨43, "DU/1997/926"⟩, ⟨72, "DU/1997/348"⟩, ⟨164, "DU/2007/343"⟩, ⟨164, "DU/2008/976"⟩, ⟨220, "DU/1997/348"⟩, ⟨260, "DU/2008/1505"⟩, ⟨260, "DU/2008/1570"⟩, ⟨260, "DU/2001/1381"⟩, ⟨289, "DU/2001/353"⟩, ⟨446, "DU/1984/76"⟩, ⟨446, "DU/2000/476"⟩, ⟨446, "DU/2000/494"⟩, ⟨446, "DU/2008/75"⟩, ⟨446, "DU/1969/242"⟩, ⟨446, "DU/1998/61"⟩, ⟨564, "DU/2006/1199"⟩, ⟨564, "DU/2007/666"⟩, ⟨578, "DU/2006/1199"⟩, ⟨613, "DU/2006/1199"⟩, ⟨752, "DU/2006/1199"⟩, ⟨802, "DU/1997/939"⟩, ⟨818, "DU/1964/93"⟩, ⟨818, "DU/1966/151"⟩, ⟨956, "DU/2006/1199"⟩, ⟨959, "DU/1992/86"⟩, ⟨1169, "DU/1964/93"⟩, ⟨1170, "DU/1964/93"⟩, ⟨1173, "DU/1964/93"⟩, ⟨1193, "DU/1964/296"⟩, ⟨1499, "DU/1966/151"⟩, ⟨1500, "DU/1991/350"⟩, ⟨1501, "DU/1992/86"⟩, ⟨1502, "DU/1994/627"⟩, ⟨1505, "DU/1995/702"⟩, ⟨1506, "DU/1997/348"⟩, ⟨1507, "DU/1997/602"⟩, ⟨1508, "DU/1999/930"⟩, ⟨1528, "DU/2001/353"⟩, ⟨1530, "DU/2004/535"⟩, ⟨1535, "DU/2006/1199"⟩, ⟨1535, "DU/2007/666"⟩, ⟨1536, "DU/2006/1539"⟩, ⟨1536, "DU/2008/1056"⟩, ⟨1536, "DU/2008/1368"⟩, ⟨1537, "DU/2007/343"⟩, ⟨1537, "DU/2008/976"⟩, ⟨1582, "DU/2004/623"⟩, ⟨1582, "DU/2006/1199"⟩, ⟨1582, "DU/2007/666"⟩, ⟨1582, "DU/2008/745"⟩, ⟨1582, "DU/2008/915"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨31, "DU/2006/625"⟩, ⟨31, "DU/2005/1019"⟩, ⟨43, "DU/2005/60"⟩, ⟨260, "DU/2008/271"⟩, ⟨289, "DU/2002/1362"⟩, ⟨289, "DU/2004/257"⟩, ⟨289, "DU/2004/1808"⟩, ⟨449, "DU/1997/117"⟩, ⟨543, "DU/2004/292"⟩, ⟨562, "DU/2007/1095"⟩, ⟨562, "DU/2004/1807"⟩, ⟨564, "DU/2007/217"⟩, ⟨662, "DU/2004/1807"⟩, ⟨802, "DU/2002/665"⟩, ⟨802, "DU/2003/1151"⟩, ⟨818, "DU/2005/1954"⟩, ⟨887, "DU/1997/117"⟩, ⟨959, "DU/2000/654"⟩, ⟨1399, "DU/2004/1807"⟩, ⟨1499, "DU/2005/1954"⟩, ⟨1500, "DU/2000/176"⟩, ⟨1501, "DU/2000/654"⟩, ⟨1502, "DU/2004/2571"⟩, ⟨1505, "DU/2004/2681"⟩, ⟨1506, "DU/2006/625"⟩, ⟨1507, "DU/2005/908"⟩, ⟨1508, "DU/2007/765"⟩, ⟨1528, "DU/2002/1362"⟩, ⟨1528, "DU/2004/257"⟩, ⟨1528, "DU/2004/1808"⟩, ⟨1529, "DU/2004/292"⟩, ⟨1534, "DU/2007/1095"⟩, ⟨1534, "DU/2004/1807"⟩, ⟨1535, "DU/2007/217"⟩, ⟨1582, "DU/2004/257"⟩, ⟨1582, "DU/2005/1341"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_11
