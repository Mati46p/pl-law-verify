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
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/747" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/1750" => .uchylony
  | "DU/2003/1966" => .uchylony
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1800" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2006/1199" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/710" => .obowiazujacy
  | "DU/2007/589" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1241" => .obowiazujacy
  | "DU/2009/157" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1981/101"⟩, ⟨3, "DU/1990/179"⟩, ⟨8, "DU/1990/462"⟩, ⟨13, "DU/1991/400"⟩, ⟨18, "DU/1991/464"⟩, ⟨32, "DU/1992/254"⟩, ⟨45, "DU/1992/428"⟩, ⟨46, "DU/1995/59"⟩, ⟨52, "DU/1997/152"⟩, ⟨57, "DU/1997/776"⟩, ⟨61, "DU/1998/1118"⟩, ⟨62, "DU/1999/1255"⟩, ⟨63, "DU/2000/306"⟩, ⟨68, "DU/2001/747"⟩, ⟨71, "DU/2002/676"⟩, ⟨82, "DU/2004/535"⟩, ⟨95, "DU/2004/2135"⟩, ⟨104, "DU/2006/708"⟩, ⟨109, "DU/2006/710"⟩, ⟨115, "DU/2006/1199"⟩, ⟨116, "DU/2007/589"⟩, ⟨119, "DU/2009/11"⟩, ⟨125, "DU/2009/157"⟩, ⟨126, "DU/2009/1240"⟩, ⟨129, "DU/2009/1241"⟩, ⟨132, "DU/2010/1482"⟩, ⟨133, "DU/2010/523"⟩, ⟨157, "DU/1997/152"⟩, ⟨159, "DU/2001/627"⟩, ⟨168, "DU/2009/1240"⟩, ⟨173, "DU/2009/1240"⟩, ⟨181, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨49, "DU/1996/410"⟩, ⟨64, "DU/2001/298"⟩, ⟨77, "DU/2003/1750"⟩, ⟨93, "DU/2004/1001"⟩, ⟨94, "DU/2004/1800"⟩, ⟨158, "DU/1996/410"⟩, ⟨161, "DU/2003/1966"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_1578
