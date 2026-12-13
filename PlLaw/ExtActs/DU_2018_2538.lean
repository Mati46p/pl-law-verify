import PlLaw.Ext

/-! DU/2018/2538: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_2538
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/2007/905" => .obowiazujacy
  | "DU/2009/1070" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2015/1223" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2017/2077" => .uchylony
  | "DU/2018/1114" => .uchylony
  | "DU/2018/1201" => .uchylony
  | "DU/2018/1271" => .uchylony
  | "DU/2018/1571" => .uchylony
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/2212" => .obowiazujacy
  | "DU/2018/2244" => .obowiazujacy
  | "DU/2018/2245" => .obowiazujacy
  | "DU/2018/2389" => .uchylony
  | "DU/2018/2538" => .obowiazujacy
  | "DU/2018/395" => .uchylony
  | "DU/2018/398" => .obowiazujacy
  | "DU/2018/650" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2009/11"⟩, ⟨2, "DU/2018/1669"⟩, ⟨2, "DU/2009/1070"⟩, ⟨11, "DU/2015/1223"⟩, ⟨29, "DU/2007/905"⟩, ⟨41, "DU/1997/553"⟩, ⟨68, "DU/2018/2538"⟩, ⟨68, "DU/2015/1223"⟩, ⟨71, "DU/2009/1240"⟩, ⟨81, "DU/2018/2245"⟩, ⟨81, "DU/2015/478"⟩, ⟨91, "DU/2009/1240"⟩, ⟨94, "DU/2018/398"⟩, ⟨94, "DU/2018/650"⟩, ⟨94, "DU/2018/1629"⟩, ⟨94, "DU/2018/2212"⟩, ⟨94, "DU/2018/2244"⟩, ⟨94, "DU/1994/591"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/1114"⟩, ⟨2, "DU/2018/1271"⟩, ⟨11, "DU/2018/1201"⟩, ⟨29, "DU/2018/1571"⟩, ⟨68, "DU/2018/1201"⟩, ⟨71, "DU/2017/2077"⟩, ⟨81, "DU/2018/2389"⟩, ⟨94, "DU/2018/395"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_2538
