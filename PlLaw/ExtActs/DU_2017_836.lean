import PlLaw.Ext

/-! DU/2017/836: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_836
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2009/1708" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2011/1038" => .obowiazujacy
  | "DU/2013/1247" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2013/779" => .obowiazujacy
  | "DU/2014/1004" => .obowiazujacy
  | "DU/2015/1640" => .obowiazujacy
  | "DU/2016/1070" => .obowiazujacy
  | "DU/2016/186" => .uchylony
  | "DU/2016/2020" => .obowiazujacy
  | "DU/2016/522" => .uchylony
  | "DU/2016/823" => .obowiazujacy
  | "DU/2016/960" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/823"⟩, ⟨0, "DU/2016/960"⟩, ⟨0, "DU/2016/1070"⟩, ⟨0, "DU/2009/417"⟩, ⟨48, "DU/2016/2020"⟩, ⟨48, "DU/2009/1708"⟩, ⟨51, "DU/2011/1038"⟩, ⟨51, "DU/2013/779"⟩, ⟨51, "DU/2013/1247"⟩, ⟨51, "DU/2013/1650"⟩, ⟨51, "DU/2014/1004"⟩, ⟨51, "DU/2015/1640"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/186"⟩, ⟨48, "DU/2016/522"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_836
