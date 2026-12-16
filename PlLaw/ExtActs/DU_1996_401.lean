import PlLaw.Ext

/-! DU/1996/401: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1996_401
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1992/450" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/1016" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2004/1800" => .uchylony
  | "DU/2005/1537" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨10, "DU/2010/1228"⟩, ⟨45, "DU/2006/1592"⟩, ⟨45, "DU/1998/1016"⟩, ⟨47, "DU/1990/179"⟩, ⟨47, "DU/1990/462"⟩, ⟨47, "DU/2018/138"⟩, ⟨57, "DU/1990/179"⟩, ⟨57, "DU/1990/462"⟩, ⟨57, "DU/2018/138"⟩, ⟨57, "DU/1991/400"⟩, ⟨60, "DU/1992/450"⟩, ⟨69, "DU/2010/1228"⟩, ⟨86, "DU/1998/1016"⟩, ⟨99, "DU/2008/1505"⟩, ⟨129, "DU/1990/179"⟩, ⟨130, "DU/2010/1228"⟩, ⟨131, "DU/2010/1228"⟩, ⟨137, "DU/1990/179"⟩, ⟨156, "DU/1990/179"⟩, ⟨159, "DU/1997/553"⟩, ⟨179, "DU/1997/555"⟩, ⟨181, "DU/2018/646"⟩, ⟨203, "DU/1990/179"⟩, ⟨219, "DU/2012/855"⟩, ⟨220, "DU/1997/939"⟩, ⟨221, "DU/1998/887"⟩, ⟨222, "DU/2000/1099"⟩, ⟨223, "DU/2004/1546"⟩, ⟨224, "DU/2005/1538"⟩, ⟨225, "DU/2015/1844"⟩, ⟨226, "DU/1997/934"⟩, ⟨227, "DU/2005/1537"⟩, ⟨231, "DU/1995/702"⟩, ⟨232, "DU/1997/926"⟩, ⟨233, "DU/1997/939"⟩, ⟨234, "DU/1998/887"⟩, ⟨235, "DU/2000/1099"⟩, ⟨237, "DU/2005/1538"⟩, ⟨238, "DU/2015/1844"⟩, ⟨255, "DU/1964/93"⟩, ⟨259, "DU/2013/628"⟩, ⟨260, "DU/2013/628"⟩, ⟨279, "DU/2010/1228"⟩, ⟨314, "DU/2012/1529"⟩, ⟨315, "DU/2002/1204"⟩, ⟨350, "DU/1990/179"⟩, ⟨353, "DU/1997/679"⟩, ⟨367, "DU/1990/179"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨313, "DU/2004/1800"⟩, ⟨337, "DU/2004/1800"⟩, ⟨338, "DU/2004/1800"⟩, ⟨354, "DU/2004/177"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1996_401
