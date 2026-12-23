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
def okRefs : List ExtRef := [⟨8, "DU/2010/1228"⟩, ⟨23, "DU/1982/147"⟩, ⟨26, "DU/1982/214"⟩, ⟨27, "DU/1990/179"⟩, ⟨92, "DU/1990/462"⟩, ⟨107, "DU/1996/491"⟩, ⟨171, "DU/1991/350"⟩, ⟨172, "DU/1991/400"⟩, ⟨176, "DU/2010/618"⟩, ⟨183, "DU/1995/702"⟩, ⟨184, "DU/1997/555"⟩, ⟨185, "DU/1997/602"⟩, ⟨188, "DU/1997/926"⟩, ⟨191, "DU/1997/939"⟩, ⟨192, "DU/1998/887"⟩, ⟨195, "DU/1999/549"⟩, ⟨196, "DU/2000/1099"⟩, ⟨197, "DU/2000/580"⟩, ⟨210, "DU/2001/1070"⟩, ⟨211, "DU/2004/1546"⟩, ⟨213, "DU/2005/1538"⟩, ⟨214, "DU/2008/1505"⟩, ⟨215, "DU/2012/855"⟩, ⟨216, "DU/2010/1228"⟩, ⟨219, "DU/2011/1371"⟩, ⟨220, "DU/2012/1529"⟩, ⟨221, "DU/2013/628"⟩, ⟨224, "DU/2014/616"⟩, ⟨229, "DU/2015/1844"⟩, ⟨230, "DU/2016/862"⟩, ⟨231, "DU/2016/1947"⟩, ⟨248, "DU/1974/141"⟩, ⟨254, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨176, "DU/1985/170"⟩, ⟨178, "DU/1990/385"⟩, ⟨178, "DU/2005/1365"⟩, ⟨198, "DU/2001/298"⟩, ⟨212, "DU/2004/1800"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_106
