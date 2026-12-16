import PlLaw.Ext

/-! DU/2010/1726: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_1726
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/464" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2001/1080" => .uchylony
  | "DU/2004/1001" => .uchylony
  | "DU/2004/2507" => .obowiazujacy
  | "DU/2004/386" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2005/1418" => .obowiazujacy
  | "DU/2005/1468" => .uchylony
  | "DU/2005/2251" => .obowiazujacy
  | "DU/2006/1121" => .obowiazujacy
  | "DU/2006/1829" => .obowiazujacy
  | "DU/2008/1507" => .obowiazujacy
  | "DU/2008/634" => .obowiazujacy
  | "DU/2008/730" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/1478" => .obowiazujacy
  | "DU/2010/1578" => .obowiazujacy
  | "DU/2010/616" => .obowiazujacy
  | "DU/2010/617" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2009/1240"⟩, ⟨31, "DU/1991/464"⟩, ⟨32, "DU/1996/561"⟩, ⟨33, "DU/1997/602"⟩, ⟨36, "DU/1997/776"⟩, ⟨39, "DU/1998/1118"⟩, ⟨42, "DU/2000/1158"⟩, ⟨43, "DU/2004/386"⟩, ⟨44, "DU/2004/535"⟩, ⟨50, "DU/2004/2507"⟩, ⟨51, "DU/2005/1418"⟩, ⟨56, "DU/2004/535"⟩, ⟨57, "DU/2006/1121"⟩, ⟨62, "DU/2006/1829"⟩, ⟨63, "DU/2008/634"⟩, ⟨64, "DU/2008/730"⟩, ⟨69, "DU/2008/1507"⟩, ⟨70, "DU/2010/616"⟩, ⟨71, "DU/2010/617"⟩, ⟨72, "DU/2010/1478"⟩, ⟨73, "DU/2010/1578"⟩, ⟨91, "DU/2005/2251"⟩, ⟨103, "DU/1991/464"⟩, ⟨103, "DU/1997/776"⟩, ⟨103, "DU/2000/1158"⟩, ⟨103, "DU/2008/1507"⟩, ⟨103, "DU/2010/1478"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨21, "DU/2001/1080"⟩, ⟨47, "DU/2004/1001"⟩, ⟨54, "DU/2005/1468"⟩, ⟨103, "DU/2004/1001"⟩, ⟨103, "DU/2005/1468"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_1726
