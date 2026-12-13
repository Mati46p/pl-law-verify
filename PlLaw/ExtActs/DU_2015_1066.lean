import PlLaw.Ext

/-! DU/2015/1066: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1066
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1985/138" => .uchylony
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/298" => .uchylony
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2002/2052" => .uchylony
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/1750" => .uchylony
  | "DU/2004/1001" => .uchylony
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/709" => .obowiazujacy
  | "DU/2006/710" => .obowiazujacy
  | "DU/2009/1322" => .uchylony
  | "DU/2009/1708" => .obowiazujacy
  | "DU/2010/154" => .uchylony
  | "DU/2010/523" => .obowiazujacy
  | "DU/2011/1599" => .uchylony
  | "DU/2011/657" => .obowiazujacy
  | "DU/2013/1340" => .uchylony
  | "DU/2013/499" => .uchylony
  | "DU/2014/1055" => .obowiazujacy
  | "DU/2014/1106" => .uchylony
  | "DU/2014/1402" => .uchylony
  | "DU/2014/1411" => .uchylony
  | "DU/2014/1414" => .uchylony
  | "DU/2014/1415" => .uchylony
  | "DU/2014/1502" => .uchylony
  | "DU/2014/159" => .uchylony
  | "DU/2014/1662" => .obowiazujacy
  | "DU/2014/170" => .uchylony
  | "DU/2014/1822" => .obowiazujacy
  | "DU/2014/253" => .uchylony
  | "DU/2014/502" => .obowiazujacy
  | "DU/2015/1045" => .obowiazujacy
  | "DU/2015/121" => .uchylony
  | "DU/2015/133" => .uchylony
  | "DU/2015/149" => .uchylony
  | "DU/2015/355" => .uchylony
  | "DU/2015/357" => .obowiazujacy
  | "DU/2015/509" => .obowiazujacy
  | "DU/2015/529" => .obowiazujacy
  | "DU/2015/636" => .uchylony
  | "DU/2015/651" => .uchylony
  | "DU/2015/694" => .obowiazujacy
  | "DU/2015/704" => .uchylony
  | "DU/2015/788" => .obowiazujacy
  | "DU/2015/855" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1999/636"⟩, ⟨46, "DU/2014/1662"⟩, ⟨46, "DU/1974/141"⟩, ⟨57, "DU/2015/529"⟩, ⟨57, "DU/2015/1045"⟩, ⟨57, "DU/1990/179"⟩, ⟨62, "DU/1990/462"⟩, ⟨67, "DU/1991/24"⟩, ⟨70, "DU/1991/400"⟩, ⟨75, "DU/2015/689"⟩, ⟨75, "DU/2015/1037"⟩, ⟨75, "DU/1998/887"⟩, ⟨83, "DU/2015/509"⟩, ⟨83, "DU/2015/694"⟩, ⟨83, "DU/2001/1070"⟩, ⟨89, "DU/2002/676"⟩, ⟨94, "DU/2002/1673"⟩, ⟨103, "DU/2014/1822"⟩, ⟨109, "DU/2015/357"⟩, ⟨124, "DU/2014/1822"⟩, ⟨124, "DU/2006/708"⟩, ⟨128, "DU/2014/1822"⟩, ⟨128, "DU/2006/710"⟩, ⟨133, "DU/2014/502"⟩, ⟨133, "DU/2014/1055"⟩, ⟨133, "DU/2006/709"⟩, ⟨134, "DU/2009/1708"⟩, ⟨137, "DU/2014/1822"⟩, ⟨137, "DU/2015/529"⟩, ⟨137, "DU/2010/523"⟩, ⟨143, "DU/2015/788"⟩, ⟨143, "DU/2015/855"⟩, ⟨143, "DU/2011/657"⟩, ⟨165, "DU/2015/689"⟩, ⟨165, "DU/2015/1037"⟩, ⟨165, "DU/1998/887"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2014/159"⟩, ⟨46, "DU/2014/1502"⟩, ⟨51, "DU/2011/1599"⟩, ⟨51, "DU/1985/138"⟩, ⟨57, "DU/2015/355"⟩, ⟨62, "DU/2014/1402"⟩, ⟨67, "DU/2015/704"⟩, ⟨70, "DU/2013/1340"⟩, ⟨75, "DU/2015/121"⟩, ⟨78, "DU/2014/170"⟩, ⟨78, "DU/2001/298"⟩, ⟨83, "DU/2015/133"⟩, ⟨89, "DU/2010/154"⟩, ⟨94, "DU/2009/1322"⟩, ⟨97, "DU/2013/499"⟩, ⟨97, "DU/2002/2052"⟩, ⟨103, "DU/2014/1414"⟩, ⟨103, "DU/2003/1750"⟩, ⟨109, "DU/2015/149"⟩, ⟨109, "DU/2004/1001"⟩, ⟨124, "DU/2014/1411"⟩, ⟨128, "DU/2014/1106"⟩, ⟨133, "DU/2014/253"⟩, ⟨134, "DU/2015/651"⟩, ⟨137, "DU/2014/1415"⟩, ⟨143, "DU/2015/636"⟩, ⟨165, "DU/2015/121"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1066
