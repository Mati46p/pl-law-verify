import PlLaw.Ext

/-! DU/1996/491: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1996_491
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
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨10, "DU/2010/1228"⟩, ⟨43, "DU/2006/1592"⟩, ⟨43, "DU/1998/1016"⟩, ⟨45, "DU/1990/179"⟩, ⟨45, "DU/1990/462"⟩, ⟨45, "DU/2018/138"⟩, ⟨55, "DU/1990/179"⟩, ⟨55, "DU/1990/462"⟩, ⟨55, "DU/2018/138"⟩, ⟨55, "DU/1991/400"⟩, ⟨58, "DU/1992/450"⟩, ⟨66, "DU/2010/1228"⟩, ⟨83, "DU/1998/1016"⟩, ⟨96, "DU/2008/1505"⟩, ⟨118, "DU/2020/2320"⟩, ⟨130, "DU/1990/179"⟩, ⟨131, "DU/2010/1228"⟩, ⟨132, "DU/2010/1228"⟩, ⟨138, "DU/1990/179"⟩, ⟨157, "DU/1990/179"⟩, ⟨162, "DU/1997/553"⟩, ⟨164, "DU/2012/855"⟩, ⟨165, "DU/1997/939"⟩, ⟨166, "DU/1998/887"⟩, ⟨167, "DU/2000/1099"⟩, ⟨168, "DU/2004/1546"⟩, ⟨169, "DU/2005/1538"⟩, ⟨170, "DU/2015/1844"⟩, ⟨171, "DU/1997/934"⟩, ⟨172, "DU/2005/1537"⟩, ⟨173, "DU/2022/1488"⟩, ⟨177, "DU/1995/702"⟩, ⟨178, "DU/1997/926"⟩, ⟨179, "DU/1997/939"⟩, ⟨180, "DU/1998/887"⟩, ⟨181, "DU/2000/1099"⟩, ⟨182, "DU/2004/1546"⟩, ⟨183, "DU/2005/1538"⟩, ⟨184, "DU/2015/1844"⟩, ⟨194, "DU/1997/555"⟩, ⟨198, "DU/1997/555"⟩, ⟨201, "DU/1964/93"⟩, ⟨205, "DU/2013/628"⟩, ⟨206, "DU/2013/628"⟩, ⟨220, "DU/2010/1228"⟩, ⟨254, "DU/2024/1221"⟩, ⟨255, "DU/2012/1529"⟩, ⟨256, "DU/2002/1204"⟩, ⟨277, "DU/2024/1221"⟩, ⟨278, "DU/2024/1221"⟩, ⟨289, "DU/1990/179"⟩, ⟨292, "DU/1997/679"⟩, ⟨293, "DU/2019/2019"⟩, ⟨306, "DU/1990/179"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1996_491
