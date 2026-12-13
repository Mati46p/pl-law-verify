import PlLaw.Ext

/-! DU/2019/399: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_399
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/179" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | "DU/2016/1496" => .uchylony
  | "DU/2017/1200" => .obowiazujacy
  | "DU/2017/1844" => .uchylony
  | "DU/2017/2186" => .uchylony
  | "DU/2017/2195" => .uchylony
  | "DU/2017/2211" => .uchylony
  | "DU/2017/570" => .uchylony
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/1510" => .uchylony
  | "DU/2018/1544" => .obowiazujacy
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/2190" => .uchylony
  | "DU/2018/2219" => .obowiazujacy
  | "DU/2019/60" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2004/2135"⟩, ⟨38, "DU/2018/1669"⟩, ⟨38, "DU/1991/179"⟩, ⟨39, "DU/2001/1381"⟩, ⟨46, "DU/2011/696"⟩, ⟨47, "DU/2006/1410"⟩, ⟨57, "DU/2006/1592"⟩, ⟨60, "DU/2011/696"⟩, ⟨65, "DU/2001/1381"⟩, ⟨78, "DU/2017/1200"⟩, ⟨81, "DU/2011/696"⟩, ⟨96, "DU/2018/1000"⟩, ⟨96, "DU/2018/1544"⟩, ⟨96, "DU/2018/1669"⟩, ⟨96, "DU/2019/60"⟩, ⟨96, "DU/2005/565"⟩, ⟨102, "DU/2018/2219"⟩, ⟨102, "DU/2011/654"⟩, ⟨104, "DU/2011/654"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/1510"⟩, ⟨38, "DU/2016/1496"⟩, ⟨39, "DU/2017/2211"⟩, ⟨47, "DU/2017/2195"⟩, ⟨57, "DU/2017/2186"⟩, ⟨60, "DU/2017/1844"⟩, ⟨81, "DU/2017/1844"⟩, ⟨96, "DU/2017/570"⟩, ⟨102, "DU/2018/2190"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_399
