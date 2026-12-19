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
def okRefs : List ExtRef := [⟨8, "DU/2010/1228"⟩, ⟨24, "DU/1982/147"⟩, ⟨27, "DU/1982/214"⟩, ⟨28, "DU/1990/179"⟩, ⟨31, "DU/1996/491"⟩, ⟨85, "DU/1996/491"⟩, ⟨93, "DU/1990/462"⟩, ⟨94, "DU/1996/491"⟩, ⟨95, "DU/1996/491"⟩, ⟨108, "DU/1996/491"⟩, ⟨153, "DU/1996/491"⟩, ⟨157, "DU/1996/491"⟩, ⟨175, "DU/1991/350"⟩, ⟨176, "DU/1991/400"⟩, ⟨180, "DU/2010/618"⟩, ⟨186, "DU/1996/491"⟩, ⟨187, "DU/1995/702"⟩, ⟨188, "DU/1997/555"⟩, ⟨189, "DU/1997/602"⟩, ⟨192, "DU/1997/926"⟩, ⟨195, "DU/1997/939"⟩, ⟨195, "DU/1996/491"⟩, ⟨196, "DU/1998/887"⟩, ⟨199, "DU/1999/549"⟩, ⟨200, "DU/2000/1099"⟩, ⟨200, "DU/1996/491"⟩, ⟨201, "DU/2000/580"⟩, ⟨214, "DU/2001/1070"⟩, ⟨215, "DU/2004/1546"⟩, ⟨217, "DU/2005/1538"⟩, ⟨217, "DU/1996/491"⟩, ⟨218, "DU/2008/1505"⟩, ⟨219, "DU/2012/855"⟩, ⟨219, "DU/1996/491"⟩, ⟨220, "DU/2010/1228"⟩, ⟨223, "DU/2011/1371"⟩, ⟨224, "DU/2012/1529"⟩, ⟨225, "DU/2013/628"⟩, ⟨228, "DU/2014/616"⟩, ⟨233, "DU/2015/1844"⟩, ⟨234, "DU/2016/862"⟩, ⟨235, "DU/2016/1947"⟩, ⟨252, "DU/1974/141"⟩, ⟨258, "DU/1974/141"⟩, ⟨277, "DU/1982/147"⟩, ⟨277, "DU/1991/350"⟩, ⟨277, "DU/1997/555"⟩, ⟨277, "DU/1998/887"⟩, ⟨277, "DU/2010/1228"⟩, ⟨277, "DU/2013/628"⟩, ⟨277, "DU/2015/1844"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨180, "DU/1985/170"⟩, ⟨182, "DU/1990/385"⟩, ⟨182, "DU/2005/1365"⟩, ⟨202, "DU/2001/298"⟩, ⟨216, "DU/2004/1800"⟩, ⟨277, "DU/2001/298"⟩, ⟨277, "DU/2004/1800"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_106
