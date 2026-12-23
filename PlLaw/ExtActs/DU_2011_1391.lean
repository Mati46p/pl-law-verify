import PlLaw.Ext

/-! DU/2011/1391: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_1391
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1216" => .uchylony
  | "DU/2001/1351" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/871" => .obowiazujacy
  | "DU/2005/1537" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1954" => .uchylony
  | "DU/2005/551" => .obowiazujacy
  | "DU/2005/60" => .uchylony
  | "DU/2005/719" => .obowiazujacy
  | "DU/2006/1077" => .obowiazujacy
  | "DU/2009/1361" => .uchylony
  | "DU/2009/341" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2010/1384" => .uchylony
  | "DU/2010/276" => .uchylony
  | "DU/2010/307" => .uchylony
  | "DU/2010/743" => .uchylony
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/397" => .uchylony
  | "DU/2011/622" => .obowiazujacy
  | "DU/2011/763" => .obowiazujacy
  | "DU/2011/767" => .obowiazujacy
  | "DU/2011/779" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2011/622"⟩, ⟨0, "DU/2011/763"⟩, ⟨0, "DU/2005/1538"⟩, ⟨51, "DU/1964/296"⟩, ⟨54, "DU/1966/151"⟩, ⟨55, "DU/1991/350"⟩, ⟨70, "DU/1992/86"⟩, ⟨78, "DU/1997/926"⟩, ⟨79, "DU/2000/1037"⟩, ⟨84, "DU/2010/1228"⟩, ⟨84, "DU/2011/779"⟩, ⟨84, "DU/2011/1175"⟩, ⟨88, "DU/2011/1175"⟩, ⟨88, "DU/2001/1351"⟩, ⟨89, "DU/2003/535"⟩, ⟨90, "DU/2004/871"⟩, ⟨90, "DU/2005/719"⟩, ⟨90, "DU/2005/1538"⟩, ⟨90, "DU/2009/341"⟩, ⟨95, "DU/2004/1546"⟩, ⟨99, "DU/2005/551"⟩, ⟨99, "DU/2005/1538"⟩, ⟨99, "DU/2006/1077"⟩, ⟨99, "DU/2011/767"⟩, ⟨100, "DU/2005/1537"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2010/1384"⟩, ⟨54, "DU/2005/1954"⟩, ⟨55, "DU/2010/307"⟩, ⟨70, "DU/2011/397"⟩, ⟨78, "DU/2005/60"⟩, ⟨84, "DU/2010/276"⟩, ⟨84, "DU/2000/1216"⟩, ⟨88, "DU/2010/743"⟩, ⟨89, "DU/2009/1361"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_1391
