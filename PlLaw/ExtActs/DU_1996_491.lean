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
  | "DU/1996/497" => .obowiazujacy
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
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/1907" => .obowiazujacy
  | "DU/2025/179" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨10, "DU/2010/1228"⟩, ⟨45, "DU/2006/1592"⟩, ⟨45, "DU/1998/1016"⟩, ⟨47, "DU/1990/179"⟩, ⟨47, "DU/1990/462"⟩, ⟨47, "DU/2018/138"⟩, ⟨57, "DU/1990/179"⟩, ⟨57, "DU/1990/462"⟩, ⟨57, "DU/2018/138"⟩, ⟨57, "DU/1991/400"⟩, ⟨60, "DU/1992/450"⟩, ⟨69, "DU/2010/1228"⟩, ⟨86, "DU/1998/1016"⟩, ⟨99, "DU/2008/1505"⟩, ⟨121, "DU/2020/2320"⟩, ⟨133, "DU/1990/179"⟩, ⟨134, "DU/2010/1228"⟩, ⟨135, "DU/2010/1228"⟩, ⟨141, "DU/1990/179"⟩, ⟨160, "DU/1990/179"⟩, ⟨163, "DU/1997/553"⟩, ⟨183, "DU/1997/555"⟩, ⟨185, "DU/2018/646"⟩, ⟨207, "DU/1990/179"⟩, ⟨223, "DU/2012/855"⟩, ⟨224, "DU/1997/939"⟩, ⟨225, "DU/1998/887"⟩, ⟨226, "DU/2000/1099"⟩, ⟨227, "DU/2004/1546"⟩, ⟨228, "DU/2005/1538"⟩, ⟨229, "DU/2015/1844"⟩, ⟨230, "DU/1997/934"⟩, ⟨231, "DU/2005/1537"⟩, ⟨232, "DU/2022/1488"⟩, ⟨236, "DU/1995/702"⟩, ⟨237, "DU/1997/926"⟩, ⟨238, "DU/1997/939"⟩, ⟨239, "DU/1998/887"⟩, ⟨240, "DU/2000/1099"⟩, ⟨241, "DU/2004/1546"⟩, ⟨242, "DU/2005/1538"⟩, ⟨243, "DU/2015/1844"⟩, ⟨261, "DU/1964/93"⟩, ⟨264, "DU/2013/628"⟩, ⟨265, "DU/2013/628"⟩, ⟨280, "DU/2010/1228"⟩, ⟨313, "DU/2024/1221"⟩, ⟨314, "DU/2012/1529"⟩, ⟨315, "DU/2002/1204"⟩, ⟨336, "DU/2024/1221"⟩, ⟨348, "DU/1990/179"⟩, ⟨351, "DU/1997/679"⟩, ⟨352, "DU/2019/2019"⟩, ⟨365, "DU/1990/179"⟩, ⟨367, "DU/2024/1907"⟩, ⟨370, "DU/2025/179"⟩, ⟨371, "DU/2024/1222"⟩, ⟨374, "DU/1996/497"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1996_491
