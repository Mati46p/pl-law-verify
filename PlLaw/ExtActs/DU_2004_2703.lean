import PlLaw.Ext

/-! DU/2004/2703: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_2703
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1981/122" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1985/49" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/149" => .obowiazujacy
  | "DU/1991/335" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/408" => .uchylony
  | "DU/1991/425" => .obowiazujacy
  | "DU/1992/428" => .obowiazujacy
  | "DU/1994/1" => .uchylony
  | "DU/1994/363" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/1995/243" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1996/283" => .uchylony
  | "DU/1996/405" => .uchylony
  | "DU/1996/42" => .obowiazujacy
  | "DU/1996/492" => .obowiazujacy
  | "DU/1996/493" => .uchylony
  | "DU/1996/497" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1996/703" => .obowiazujacy
  | "DU/1996/775" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/604" => .obowiazujacy
  | "DU/1997/754" => .uchylony
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/777" => .obowiazujacy
  | "DU/1997/884" => .obowiazujacy
  | "DU/1998/1014" => .uchylony
  | "DU/1998/575" => .uchylony
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/483" => .uchylony
  | "DU/1999/802" => .uchylony
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2000/1156" => .uchylony
  | "DU/2000/1193" => .obowiazujacy
  | "DU/2000/852" => .uchylony
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1229" => .uchylony
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/1403" => .uchylony
  | "DU/2001/1800" => .obowiazujacy
  | "DU/2001/209" => .uchylony
  | "DU/2001/577" => .uchylony
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/804" => .uchylony
  | "DU/2001/857" => .uchylony
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1230" => .uchylony
  | "DU/2002/1231" => .uchylony
  | "DU/2002/1386" => .obowiazujacy
  | "DU/2002/1396" => .uchylony
  | "DU/2002/1397" => .uchylony
  | "DU/2002/1399" => .uchylony
  | "DU/2002/1761" => .uchylony
  | "DU/2002/2055" => .obowiazujacy
  | "DU/2002/253" => .obowiazujacy
  | "DU/2002/447" => .uchylony
  | "DU/2002/58" => .uchylony
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/804" => .obowiazujacy
  | "DU/2002/85" => .uchylony
  | "DU/2002/981" => .uchylony
  | "DU/2002/982" => .uchylony
  | "DU/2002/984" => .uchylony
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2003/1299" => .uchylony
  | "DU/2003/1326" => .uchylony
  | "DU/2003/1454" => .obowiazujacy
  | "DU/2003/148" => .uchylony
  | "DU/2003/1502" => .uchylony
  | "DU/2003/1652" => .obowiazujacy
  | "DU/2003/1750" => .uchylony
  | "DU/2003/1840" => .obowiazujacy
  | "DU/2003/1936" => .obowiazujacy
  | "DU/2003/1953" => .obowiazujacy
  | "DU/2003/1957" => .obowiazujacy
  | "DU/2003/199" => .uchylony
  | "DU/2003/2256" => .obowiazujacy
  | "DU/2003/515" => .uchylony
  | "DU/2003/717" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1207" => .obowiazujacy
  | "DU/2004/1267" => .uchylony
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2004/1492" => .obowiazujacy
  | "DU/2004/1537" => .obowiazujacy
  | "DU/2004/1641" => .uchylony
  | "DU/2004/1711" => .uchylony
  | "DU/2004/177" => .uchylony
  | "DU/2004/1800" => .uchylony
  | "DU/2004/1808" => .uchylony
  | "DU/2004/2086" => .uchylony
  | "DU/2004/2088" => .uchylony
  | "DU/2004/2268" => .uchylony
  | "DU/2004/2390" => .uchylony
  | "DU/2004/2571" => .uchylony
  | "DU/2004/2572" => .uchylony
  | "DU/2004/27" => .uchylony
  | "DU/2004/287" => .obowiazujacy
  | "DU/2004/41" => .obowiazujacy
  | "DU/2004/533" => .uchylony
  | "DU/2004/593" => .obowiazujacy
  | "DU/2004/622" => .obowiazujacy
  | "DU/2004/877" => .obowiazujacy
  | "DU/2004/895" => .obowiazujacy
  | "DU/2004/94" => .uchylony
  | "DU/2004/959" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨33, "DU/2002/2055"⟩, ⟨33, "DU/1981/122"⟩, ⟨36, "DU/1982/230"⟩, ⟨39, "DU/1983/173"⟩, ⟨40, "DU/1985/49"⟩, ⟨41, "DU/1985/60"⟩, ⟨44, "DU/1990/179"⟩, ⟨51, "DU/1990/462"⟩, ⟨52, "DU/1991/149"⟩, ⟨53, "DU/2003/1652"⟩, ⟨53, "DU/2004/41"⟩, ⟨53, "DU/2004/895"⟩, ⟨53, "DU/1991/131"⟩, ⟨54, "DU/1991/335"⟩, ⟨55, "DU/1991/400"⟩, ⟨57, "DU/1991/425"⟩, ⟨70, "DU/2001/1800"⟩, ⟨70, "DU/2003/1454"⟩, ⟨70, "DU/1992/428"⟩, ⟨78, "DU/1994/363"⟩, ⟨79, "DU/1994/627"⟩, ⟨85, "DU/1995/243"⟩, ⟨86, "DU/1995/439"⟩, ⟨87, "DU/1996/42"⟩, ⟨87, "DU/1997/770"⟩, ⟨87, "DU/2000/1193"⟩, ⟨87, "DU/2003/2256"⟩, ⟨102, "DU/1996/497"⟩, ⟨102, "DU/1996/775"⟩, ⟨103, "DU/2003/717"⟩, ⟨103, "DU/1996/492"⟩, ⟨104, "DU/1996/561"⟩, ⟨105, "DU/1996/703"⟩, ⟨108, "DU/1997/557"⟩, ⟨111, "DU/1997/602"⟩, ⟨114, "DU/1997/604"⟩, ⟨117, "DU/1997/769"⟩, ⟨121, "DU/1997/777"⟩, ⟨121, "DU/2003/1957"⟩, ⟨128, "DU/1997/884"⟩, ⟨131, "DU/1999/1255"⟩, ⟨134, "DU/2000/1099"⟩, ⟨138, "DU/2001/627"⟩, ⟨156, "DU/2001/1070"⟩, ⟨157, "DU/2001/1353"⟩, ⟨158, "DU/2001/1371"⟩, ⟨161, "DU/2001/1381"⟩, ⟨164, "DU/2002/253"⟩, ⟨165, "DU/2002/676"⟩, ⟨171, "DU/2002/804"⟩, ⟨172, "DU/2002/1112"⟩, ⟨182, "DU/2002/1386"⟩, ⟨183, "DU/2003/1152"⟩, ⟨183, "DU/2004/225"⟩, ⟨183, "DU/2004/959"⟩, ⟨183, "DU/2004/1492"⟩, ⟨184, "DU/2004/959"⟩, ⟨189, "DU/2003/1840"⟩, ⟨189, "DU/2004/1291"⟩, ⟨190, "DU/2003/1936"⟩, ⟨191, "DU/2003/1953"⟩, ⟨194, "DU/2003/2050"⟩, ⟨195, "DU/2004/959"⟩, ⟨202, "DU/2004/959"⟩, ⟨202, "DU/2004/1207"⟩, ⟨202, "DU/2004/1537"⟩, ⟨203, "DU/2004/287"⟩, ⟨203, "DU/2004/877"⟩, ⟨207, "DU/2004/593"⟩, ⟨210, "DU/2004/622"⟩, ⟨233, "DU/1985/60"⟩, ⟨233, "DU/1994/627"⟩, ⟨234, "DU/1997/777"⟩, ⟨234, "DU/2003/1957"⟩, ⟨235, "DU/2003/1840"⟩, ⟨235, "DU/2004/1291"⟩, ⟨239, "DU/1996/561"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2003/148"⟩, ⟨0, "DU/1998/1014"⟩, ⟨33, "DU/2002/981"⟩, ⟨36, "DU/2002/1231"⟩, ⟨39, "DU/2002/1396"⟩, ⟨40, "DU/1998/575"⟩, ⟨41, "DU/2004/2086"⟩, ⟨44, "DU/2002/58"⟩, ⟨51, "DU/2002/1399"⟩, ⟨53, "DU/2003/1502"⟩, ⟨54, "DU/2002/982"⟩, ⟨55, "DU/2002/1230"⟩, ⟨56, "DU/1991/408"⟩, ⟨57, "DU/2004/2572"⟩, ⟨64, "DU/2004/27"⟩, ⟨70, "DU/2001/577"⟩, ⟨70, "DU/2002/984"⟩, ⟨73, "DU/2002/85"⟩, ⟨73, "DU/1994/1"⟩, ⟨74, "DU/1994/96"⟩, ⟨79, "DU/2004/2571"⟩, ⟨90, "DU/2002/1761"⟩, ⟨90, "DU/1996/283"⟩, ⟨91, "DU/2004/1711"⟩, ⟨91, "DU/1996/405"⟩, ⟨98, "DU/2004/1267"⟩, ⟨101, "DU/1996/493"⟩, ⟨103, "DU/2003/199"⟩, ⟨103, "DU/2004/2390"⟩, ⟨104, "DU/2002/1397"⟩, ⟨111, "DU/2003/515"⟩, ⟨114, "DU/2001/857"⟩, ⟨117, "DU/2001/209"⟩, ⟨120, "DU/2002/447"⟩, ⟨120, "DU/1997/754"⟩, ⟨128, "DU/2004/2268"⟩, ⟨129, "DU/1999/483"⟩, ⟨130, "DU/2004/1641"⟩, ⟨130, "DU/1999/802"⟩, ⟨135, "DU/2000/1156"⟩, ⟨147, "DU/2001/804"⟩, ⟨151, "DU/2001/1229"⟩, ⟨155, "DU/2001/1403"⟩, ⟨158, "DU/2004/2088"⟩, ⟨161, "DU/2004/533"⟩, ⟨184, "DU/2003/1299"⟩, ⟨184, "DU/2004/1808"⟩, ⟨185, "DU/2003/1326"⟩, ⟨185, "DU/2003/1750"⟩, ⟨185, "DU/2004/177"⟩, ⟨185, "DU/2004/1800"⟩, ⟨195, "DU/2004/94"⟩, ⟨195, "DU/2004/1808"⟩, ⟨202, "DU/2004/177"⟩, ⟨207, "DU/2004/1001"⟩, ⟨213, "DU/2004/1001"⟩, ⟨216, "DU/2004/1800"⟩, ⟨219, "DU/2004/2390"⟩, ⟨233, "DU/2004/2086"⟩, ⟨233, "DU/2004/2571"⟩, ⟨237, "DU/2000/852"⟩, ⟨239, "DU/2002/1397"⟩, ⟨239, "DU/2004/1711"⟩, ⟨239, "DU/1996/405"⟩, ⟨242, "DU/2004/1267"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_2703
