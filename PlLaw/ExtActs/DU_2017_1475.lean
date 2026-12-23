import PlLaw.Ext

/-! DU/2017/1475: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_1475
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2000/580" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/206" => .obowiazujacy
  | "DU/2010/615" => .uchylony
  | "DU/2014/1146" => .obowiazujacy
  | "DU/2015/1960" => .obowiazujacy
  | "DU/2015/349" => .obowiazujacy
  | "DU/2015/378" => .obowiazujacy
  | "DU/2015/525" => .uchylony
  | "DU/2016/1822" => .uchylony
  | "DU/2016/1870" => .uchylony
  | "DU/2016/1933" => .obowiazujacy
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/2045" => .uchylony
  | "DU/2016/2260" => .obowiazujacy
  | "DU/2016/359" => .uchylony
  | "DU/2016/486" => .uchylony
  | "DU/2016/64" => .obowiazujacy
  | "DU/2016/930" => .uchylony
  | "DU/2016/963" => .uchylony
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2017/1201" => .uchylony
  | "DU/2017/1376" => .uchylony
  | "DU/2017/1460" => .uchylony
  | "DU/2017/5" => .obowiazujacy
  | "DU/2017/562" => .uchylony
  | "DU/2017/624" => .obowiazujacy
  | "DU/2017/678" => .uchylony
  | "DU/2017/730" => .obowiazujacy
  | "DU/2017/859" => .obowiazujacy
  | "DU/2017/935" => .obowiazujacy
  | "DU/2017/976" => .obowiazujacy
  | "DU/2017/986" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2014/1146"⟩, ⟨88, "DU/1964/296"⟩, ⟨91, "DU/1966/151"⟩, ⟨94, "DU/2016/1948"⟩, ⟨94, "DU/2016/2260"⟩, ⟨94, "DU/2017/730"⟩, ⟨94, "DU/2017/935"⟩, ⟨94, "DU/1998/576"⟩, ⟨97, "DU/1998/887"⟩, ⟨101, "DU/2000/580"⟩, ⟨104, "DU/2016/2260"⟩, ⟨104, "DU/2017/1089"⟩, ⟨104, "DU/2000/1158"⟩, ⟨115, "DU/2004/593"⟩, ⟨121, "DU/2006/1658"⟩, ⟨135, "DU/2015/1960"⟩, ⟨135, "DU/2016/1948"⟩, ⟨135, "DU/2016/2260"⟩, ⟨135, "DU/2017/935"⟩, ⟨135, "DU/2017/976"⟩, ⟨135, "DU/2009/206"⟩, ⟨136, "DU/2009/1240"⟩, ⟨161, "DU/2016/1933"⟩, ⟨161, "DU/2016/2260"⟩, ⟨161, "DU/2017/859"⟩, ⟨162, "DU/2017/624"⟩, ⟨162, "DU/2017/892"⟩, ⟨162, "DU/2017/935"⟩, ⟨162, "DU/2015/349"⟩, ⟨163, "DU/2015/378"⟩, ⟨163, "DU/2017/5"⟩, ⟨173, "DU/2016/64"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1460"⟩, ⟨88, "DU/2016/1822"⟩, ⟨91, "DU/2017/1201"⟩, ⟨94, "DU/2016/486"⟩, ⟨97, "DU/2016/963"⟩, ⟨101, "DU/2017/678"⟩, ⟨104, "DU/2016/359"⟩, ⟨115, "DU/2016/930"⟩, ⟨121, "DU/2017/1376"⟩, ⟨135, "DU/2015/525"⟩, ⟨136, "DU/2016/1870"⟩, ⟨161, "DU/2016/2045"⟩, ⟨161, "DU/2010/615"⟩, ⟨162, "DU/2017/562"⟩, ⟨173, "DU/2017/986"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_1475
