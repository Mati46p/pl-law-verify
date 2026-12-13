import PlLaw.Ext

/-! DU/2016/1078: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1078
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/2000/1216" => .uchylony
  | "DU/2001/298" => .uchylony
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/1750" => .uchylony
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/709" => .obowiazujacy
  | "DU/2006/710" => .obowiazujacy
  | "DU/2009/1323" => .uchylony
  | "DU/2014/1402" => .uchylony
  | "DU/2014/1411" => .uchylony
  | "DU/2014/1414" => .uchylony
  | "DU/2014/253" => .uchylony
  | "DU/2015/1929" => .uchylony
  | "DU/2015/2023" => .obowiazujacy
  | "DU/2015/355" => .uchylony
  | "DU/2015/990" => .uchylony
  | "DU/2016/147" => .obowiazujacy
  | "DU/2016/299" => .uchylony
  | "DU/2016/437" => .obowiazujacy
  | "DU/2016/552" => .uchylony
  | "DU/2016/603" => .uchylony
  | "DU/2016/615" => .obowiazujacy
  | "DU/2016/720" => .uchylony
  | "DU/2016/740" => .uchylony
  | "DU/2016/904" => .obowiazujacy
  | "DU/2016/960" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/2016/904"⟩, ⟨88, "DU/1990/179"⟩, ⟨89, "DU/1990/462"⟩, ⟨90, "DU/2016/960"⟩, ⟨90, "DU/1991/400"⟩, ⟨91, "DU/2016/904"⟩, ⟨91, "DU/2016/960"⟩, ⟨92, "DU/2015/2023"⟩, ⟨92, "DU/2016/147"⟩, ⟨92, "DU/2016/437"⟩, ⟨92, "DU/2016/904"⟩, ⟨92, "DU/2016/960"⟩, ⟨92, "DU/2002/676"⟩, ⟨93, "DU/2006/708"⟩, ⟨94, "DU/2016/904"⟩, ⟨94, "DU/2016/960"⟩, ⟨94, "DU/2006/710"⟩, ⟨98, "DU/2006/709"⟩, ⟨99, "DU/2016/615"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨88, "DU/2015/355"⟩, ⟨89, "DU/2014/1402"⟩, ⟨90, "DU/2016/603"⟩, ⟨91, "DU/2016/552"⟩, ⟨91, "DU/2001/298"⟩, ⟨92, "DU/2015/1929"⟩, ⟨93, "DU/2014/1411"⟩, ⟨94, "DU/2016/740"⟩, ⟨95, "DU/2015/990"⟩, ⟨95, "DU/2009/1323"⟩, ⟨97, "DU/2014/1414"⟩, ⟨97, "DU/2003/1750"⟩, ⟨98, "DU/2014/253"⟩, ⟨99, "DU/2016/299"⟩, ⟨99, "DU/2000/1216"⟩, ⟨100, "DU/2016/720"⟩, ⟨100, "DU/1991/442"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1078
