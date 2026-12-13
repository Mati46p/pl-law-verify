import PlLaw.Ext

/-! DU/2016/1472: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1472
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/2001/298" => .uchylony
  | "DU/2001/733" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2014/1402" => .uchylony
  | "DU/2014/150" => .uchylony
  | "DU/2015/1322" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2015/2164" => .uchylony
  | "DU/2015/355" => .uchylony
  | "DU/2016/1020" => .obowiazujacy
  | "DU/2016/1165" => .obowiazujacy
  | "DU/2016/1228" => .obowiazujacy
  | "DU/2016/1244" => .obowiazujacy
  | "DU/2016/1250" => .obowiazujacy
  | "DU/2016/1265" => .obowiazujacy
  | "DU/2016/290" => .uchylony
  | "DU/2016/552" => .uchylony
  | "DU/2016/599" => .uchylony
  | "DU/2016/603" => .uchylony
  | "DU/2016/831" => .obowiazujacy
  | "DU/2016/868" => .obowiazujacy
  | "DU/2016/904" => .obowiazujacy
  | "DU/2016/960" => .obowiazujacy
  | "DU/2016/961" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/2015/1322"⟩, ⟨8, "DU/1990/179"⟩, ⟨9, "DU/1990/462"⟩, ⟨10, "DU/2016/960"⟩, ⟨10, "DU/1991/400"⟩, ⟨11, "DU/2016/904"⟩, ⟨11, "DU/2016/960"⟩, ⟨11, "DU/2016/1250"⟩, ⟨12, "DU/2015/1322"⟩, ⟨12, "DU/2015/1777"⟩, ⟨12, "DU/2016/8"⟩, ⟨12, "DU/2016/1250"⟩, ⟨12, "DU/2001/733"⟩, ⟨62, "DU/2016/831"⟩, ⟨62, "DU/2016/996"⟩, ⟨62, "DU/2016/1020"⟩, ⟨62, "DU/2016/1250"⟩, ⟨62, "DU/2016/1265"⟩, ⟨67, "DU/2016/961"⟩, ⟨67, "DU/2016/1165"⟩, ⟨67, "DU/2016/1250"⟩, ⟨67, "DU/1994/414"⟩, ⟨81, "DU/2016/868"⟩, ⟨81, "DU/2016/1228"⟩, ⟨81, "DU/2016/1244"⟩, ⟨81, "DU/1966/151"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨8, "DU/2015/355"⟩, ⟨9, "DU/2014/1402"⟩, ⟨10, "DU/2016/603"⟩, ⟨11, "DU/2016/552"⟩, ⟨11, "DU/2001/298"⟩, ⟨12, "DU/2014/150"⟩, ⟨62, "DU/2015/2164"⟩, ⟨62, "DU/2004/177"⟩, ⟨67, "DU/2016/290"⟩, ⟨81, "DU/2016/599"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1472
