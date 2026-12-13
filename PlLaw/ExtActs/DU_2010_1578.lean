import PlLaw.Ext

/-! DU/2010/1578: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_1578
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1981/101" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/428" => .obowiazujacy
  | "DU/1995/59" => .obowiazujacy
  | "DU/1996/410" => .uchylony
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2001/298" => .uchylony
  | "DU/2001/577" => .uchylony
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/747" => .obowiazujacy
  | "DU/2002/1440" => .uchylony
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/1750" => .uchylony
  | "DU/2003/1966" => .uchylony
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1712" => .uchylony
  | "DU/2004/1800" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2005/1468" => .uchylony
  | "DU/2005/1997" => .uchylony
  | "DU/2006/1199" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/710" => .obowiazujacy
  | "DU/2006/858" => .uchylony
  | "DU/2007/1033" => .obowiazujacy
  | "DU/2007/1700" => .uchylony
  | "DU/2007/1701" => .uchylony
  | "DU/2007/277" => .uchylony
  | "DU/2007/589" => .obowiazujacy
  | "DU/2008/1027" => .uchylony
  | "DU/2008/150" => .uchylony
  | "DU/2008/415" => .uchylony
  | "DU/2008/857" => .uchylony
  | "DU/2009/11" => .obowiazujacy
  | "DU/2009/1217" => .uchylony
  | "DU/2009/1227" => .uchylony
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1241" => .obowiazujacy
  | "DU/2009/157" => .obowiazujacy
  | "DU/2009/1706" => .obowiazujacy
  | "DU/2009/68" => .uchylony
  | "DU/2009/97" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2010/1407" => .uchylony
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2010/1475" => .obowiazujacy
  | "DU/2010/154" => .uchylony
  | "DU/2010/278" => .uchylony
  | "DU/2010/523" => .obowiazujacy
  | "DU/2010/526" => .uchylony
  | "DU/2010/593" => .uchylony
  | "DU/2010/857" => .obowiazujacy
  | "DU/2010/903" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1981/101"⟩, ⟨3, "DU/1990/179"⟩, ⟨8, "DU/1990/462"⟩, ⟨13, "DU/2009/97"⟩, ⟨13, "DU/2010/857"⟩, ⟨13, "DU/2010/1228"⟩, ⟨13, "DU/1991/400"⟩, ⟨18, "DU/1991/464"⟩, ⟨31, "DU/1992/254"⟩, ⟨44, "DU/1992/428"⟩, ⟨45, "DU/1995/59"⟩, ⟨48, "DU/2009/1706"⟩, ⟨51, "DU/1997/152"⟩, ⟨56, "DU/2010/1427"⟩, ⟨56, "DU/2010/1475"⟩, ⟨56, "DU/1997/776"⟩, ⟨60, "DU/2010/224"⟩, ⟨60, "DU/2010/903"⟩, ⟨60, "DU/1998/1118"⟩, ⟨61, "DU/1999/1255"⟩, ⟨62, "DU/2000/306"⟩, ⟨67, "DU/2007/1033"⟩, ⟨67, "DU/2009/97"⟩, ⟨67, "DU/2001/747"⟩, ⟨70, "DU/2010/1228"⟩, ⟨70, "DU/2002/676"⟩, ⟨80, "DU/2004/535"⟩, ⟨93, "DU/2004/2135"⟩, ⟨104, "DU/2006/708"⟩, ⟨109, "DU/2006/710"⟩, ⟨114, "DU/2006/1199"⟩, ⟨115, "DU/2007/589"⟩, ⟨118, "DU/2009/11"⟩, ⟨124, "DU/2009/157"⟩, ⟨125, "DU/2009/1240"⟩, ⟨128, "DU/2009/1241"⟩, ⟨131, "DU/2010/1482"⟩, ⟨132, "DU/2010/523"⟩, ⟨132, "DU/2010/1228"⟩, ⟨156, "DU/1997/152"⟩, ⟨158, "DU/2001/627"⟩, ⟨160, "DU/2010/857"⟩, ⟨167, "DU/2009/1240"⟩, ⟨172, "DU/2009/1240"⟩, ⟨180, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3, "DU/2007/277"⟩, ⟨8, "DU/2005/1997"⟩, ⟨13, "DU/2009/68"⟩, ⟨18, "DU/2007/1700"⟩, ⟨31, "DU/2002/1440"⟩, ⟨44, "DU/2001/577"⟩, ⟨45, "DU/2007/1701"⟩, ⟨48, "DU/2009/1217"⟩, ⟨48, "DU/1996/410"⟩, ⟨51, "DU/2008/857"⟩, ⟨56, "DU/2010/1407"⟩, ⟨60, "DU/2009/1227"⟩, ⟨63, "DU/2004/1712"⟩, ⟨63, "DU/2001/298"⟩, ⟨67, "DU/2006/858"⟩, ⟨67, "DU/2010/278"⟩, ⟨70, "DU/2010/154"⟩, ⟨75, "DU/2010/593"⟩, ⟨75, "DU/2003/1750"⟩, ⟨91, "DU/2008/415"⟩, ⟨91, "DU/2004/1001"⟩, ⟨92, "DU/2004/1800"⟩, ⟨93, "DU/2008/1027"⟩, ⟨101, "DU/2005/1468"⟩, ⟨157, "DU/1996/410"⟩, ⟨158, "DU/2008/150"⟩, ⟨160, "DU/2010/526"⟩, ⟨160, "DU/2003/1966"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_1578
