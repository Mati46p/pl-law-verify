import PlLaw.Ext

/-! DU/2018/756: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_756
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1995/433" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2001/734" => .obowiazujacy
  | "DU/2002/1922" => .obowiazujacy
  | "DU/2004/1533" => .uchylony
  | "DU/2005/1241" => .uchylony
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2006/1844" => .obowiazujacy
  | "DU/2011/1385" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2016/1610" => .uchylony
  | "DU/2016/825" => .uchylony
  | "DU/2017/1023" => .uchylony
  | "DU/2017/1392" => .uchylony
  | "DU/2017/1442" => .obowiazujacy
  | "DU/2017/1529" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2017/180" => .uchylony
  | "DU/2017/2161" => .obowiazujacy
  | "DU/2017/650" => .uchylony
  | "DU/2017/79" => .uchylony
  | "DU/2018/133" => .uchylony
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/155" => .uchylony
  | "DU/2018/512" => .uchylony
  | "DU/2018/650" => .obowiazujacy
  | "DU/2018/685" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2006/1844"⟩, ⟨54, "DU/2017/1442"⟩, ⟨54, "DU/2017/1529"⟩, ⟨54, "DU/2018/374"⟩, ⟨54, "DU/2001/733"⟩, ⟨105, "DU/1964/296"⟩, ⟨106, "DU/2018/138"⟩, ⟨106, "DU/1995/433"⟩, ⟨109, "DU/2017/1442"⟩, ⟨109, "DU/1995/654"⟩, ⟨110, "DU/2001/734"⟩, ⟨113, "DU/2017/1529"⟩, ⟨113, "DU/2002/1922"⟩, ⟨114, "DU/2017/1566"⟩, ⟨114, "DU/2018/650"⟩, ⟨114, "DU/2011/1385"⟩, ⟨119, "DU/2017/1529"⟩, ⟨119, "DU/2017/1566"⟩, ⟨119, "DU/2015/1777"⟩, ⟨120, "DU/2017/1529"⟩, ⟨120, "DU/2017/2161"⟩, ⟨146, "DU/2018/685"⟩, ⟨146, "DU/2005/1539"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1392"⟩, ⟨54, "DU/2016/1610"⟩, ⟨105, "DU/2018/155"⟩, ⟨106, "DU/2018/133"⟩, ⟨109, "DU/2017/79"⟩, ⟨110, "DU/2017/180"⟩, ⟨113, "DU/2017/650"⟩, ⟨114, "DU/2016/825"⟩, ⟨119, "DU/2017/1023"⟩, ⟨146, "DU/2018/512"⟩, ⟨194, "DU/2004/1533"⟩, ⟨194, "DU/2005/1241"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_756
