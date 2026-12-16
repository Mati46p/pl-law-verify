import PlLaw.Ext

/-! DU/2018/106: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_106
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/147" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1985/170" => .uchylony
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/385" => .uchylony
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1996/491" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/549" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2000/580" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/298" => .uchylony
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2005/1365" => .uchylony
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2011/1371" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2014/616" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/862" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/1982/147"⟩, ⟨10, "DU/1982/214"⟩, ⟨11, "DU/1990/179"⟩, ⟨14, "DU/1996/491"⟩, ⟨68, "DU/1996/491"⟩, ⟨76, "DU/1990/462"⟩, ⟨77, "DU/1996/491"⟩, ⟨78, "DU/1996/491"⟩, ⟨122, "DU/1996/491"⟩, ⟨126, "DU/1996/491"⟩, ⟨144, "DU/1991/350"⟩, ⟨145, "DU/1991/400"⟩, ⟨149, "DU/2010/618"⟩, ⟨155, "DU/1996/491"⟩, ⟨156, "DU/1995/702"⟩, ⟨157, "DU/1997/555"⟩, ⟨158, "DU/1997/602"⟩, ⟨161, "DU/1997/926"⟩, ⟨164, "DU/1997/939"⟩, ⟨164, "DU/1996/491"⟩, ⟨165, "DU/1998/887"⟩, ⟨168, "DU/1999/549"⟩, ⟨169, "DU/2000/1099"⟩, ⟨169, "DU/1996/491"⟩, ⟨170, "DU/2000/580"⟩, ⟨183, "DU/2001/1070"⟩, ⟨184, "DU/2004/1546"⟩, ⟨186, "DU/2005/1538"⟩, ⟨186, "DU/1996/491"⟩, ⟨187, "DU/2008/1505"⟩, ⟨188, "DU/2012/855"⟩, ⟨188, "DU/1996/491"⟩, ⟨189, "DU/2010/1228"⟩, ⟨192, "DU/2011/1371"⟩, ⟨193, "DU/2012/1529"⟩, ⟨194, "DU/2013/628"⟩, ⟨197, "DU/2014/616"⟩, ⟨202, "DU/2015/1844"⟩, ⟨203, "DU/2016/862"⟩, ⟨204, "DU/2016/1947"⟩, ⟨221, "DU/1974/141"⟩, ⟨227, "DU/1974/141"⟩, ⟨246, "DU/1982/147"⟩, ⟨246, "DU/1991/350"⟩, ⟨246, "DU/1997/555"⟩, ⟨246, "DU/1998/887"⟩, ⟨246, "DU/2010/1228"⟩, ⟨246, "DU/2013/628"⟩, ⟨246, "DU/2015/1844"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨149, "DU/1985/170"⟩, ⟨151, "DU/1990/385"⟩, ⟨151, "DU/2005/1365"⟩, ⟨171, "DU/2001/298"⟩, ⟨185, "DU/2004/1800"⟩, ⟨246, "DU/2001/298"⟩, ⟨246, "DU/2004/1800"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_106
