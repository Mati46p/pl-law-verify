import PlLaw.Ext

/-! DU/2016/266: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_266
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/131" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/2000/856" => .obowiazujacy
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2003/449" => .obowiazujacy
  | "DU/2003/594" => .obowiazujacy
  | "DU/2006/1199" => .obowiazujacy
  | "DU/2006/1200" => .obowiazujacy
  | "DU/2007/1031" => .obowiazujacy
  | "DU/2007/1379" => .obowiazujacy
  | "DU/2007/343" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2007/905" => .obowiazujacy
  | "DU/2009/1070" => .obowiazujacy
  | "DU/2009/700" => .obowiazujacy
  | "DU/2010/1496" => .uchylony
  | "DU/2010/404" => .obowiazujacy
  | "DU/2011/1386" => .obowiazujacy
  | "DU/2011/551" => .uchylony
  | "DU/2011/789" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2012/1203" => .obowiazujacy
  | "DU/2013/1160" => .obowiazujacy
  | "DU/2015/1223" => .obowiazujacy
  | "DU/2015/1265" => .obowiazujacy
  | "DU/2015/1272" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/943"⟩, ⟨5, "DU/1991/131"⟩, ⟨8, "DU/1997/348"⟩, ⟨11, "DU/1997/602"⟩, ⟨12, "DU/2000/856"⟩, ⟨13, "DU/2001/18"⟩, ⟨17, "DU/2001/627"⟩, ⟨23, "DU/2003/449"⟩, ⟨26, "DU/2003/594"⟩, ⟨27, "DU/2006/1200"⟩, ⟨28, "DU/2006/1199"⟩, ⟨32, "DU/2007/343"⟩, ⟨33, "DU/2007/590"⟩, ⟨34, "DU/2007/905"⟩, ⟨35, "DU/2007/1031"⟩, ⟨36, "DU/2007/1379"⟩, ⟨37, "DU/2009/700"⟩, ⟨40, "DU/2009/1070"⟩, ⟨43, "DU/2010/404"⟩, ⟨51, "DU/2011/981"⟩, ⟨55, "DU/2011/789"⟩, ⟨56, "DU/2011/1386"⟩, ⟨59, "DU/2012/1203"⟩, ⟨60, "DU/2013/1160"⟩, ⟨63, "DU/2015/1223"⟩, ⟨68, "DU/2015/1265"⟩, ⟨69, "DU/2015/1272"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨44, "DU/2010/1496"⟩, ⟨48, "DU/2011/551"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_266
