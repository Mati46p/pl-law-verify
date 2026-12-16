import PlLaw.Ext

/-! DU/2016/1454: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1454
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2004/1206" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2014/1448" => .uchylony
  | "DU/2014/1856" => .obowiazujacy
  | "DU/2015/1240" => .obowiazujacy
  | "DU/2016/1454" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2017/1221" => .uchylony
  | "DU/2017/1376" => .uchylony
  | "DU/2017/1475" => .obowiazujacy
  | "DU/2017/1523" => .uchylony
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2017/1926" => .obowiazujacy
  | "DU/2017/201" => .uchylony
  | "DU/2017/2077" => .uchylony
  | "DU/2017/2409" => .obowiazujacy
  | "DU/2017/2491" => .obowiazujacy
  | "DU/2017/379" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/1454"⟩, ⟨0, "DU/2016/1948"⟩, ⟨0, "DU/2017/379"⟩, ⟨0, "DU/2017/1926"⟩, ⟨0, "DU/2017/2409"⟩, ⟨0, "DU/2000/718"⟩, ⟨2, "DU/2016/1454"⟩, ⟨3, "DU/2016/1948"⟩, ⟨3, "DU/2017/379"⟩, ⟨3, "DU/2017/1926"⟩, ⟨3, "DU/2017/2409"⟩, ⟨18, "DU/2014/1856"⟩, ⟨18, "DU/2015/1240"⟩, ⟨18, "DU/2016/1948"⟩, ⟨18, "DU/2017/1566"⟩, ⟨18, "DU/2017/1475"⟩, ⟨18, "DU/2004/1206"⟩, ⟨18, "DU/2006/1658"⟩, ⟨26, "DU/2017/2491"⟩, ⟨26, "DU/2004/535"⟩, ⟨39, "DU/2016/1947"⟩, ⟨39, "DU/1997/926"⟩, ⟨78, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1523"⟩, ⟨18, "DU/2014/1448"⟩, ⟨18, "DU/2017/1376"⟩, ⟨26, "DU/2017/1221"⟩, ⟨39, "DU/2017/201"⟩, ⟨78, "DU/2017/2077"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1454
