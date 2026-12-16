import PlLaw.Ext

/-! DU/2020/1493: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_1493
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/2001/1083" => .uchylony
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2010/679" => .uchylony
  | "DU/2011/1038" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | "DU/2015/1994" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | "DU/2016/823" => .obowiazujacy
  | "DU/2017/2217" => .obowiazujacy
  | "DU/2017/599" => .obowiazujacy
  | "DU/2019/399" => .obowiazujacy
  | "DU/2020/1262" => .obowiazujacy
  | "DU/2020/1291" => .obowiazujacy
  | "DU/2020/1492" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2020/567" => .obowiazujacy
  | "DU/2020/695" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/152"⟩, ⟨15, "DU/2001/1381"⟩, ⟨38, "DU/2004/2135"⟩, ⟨253, "DU/2005/1485"⟩, ⟨256, "DU/2006/1225"⟩, ⟨261, "DU/2008/1570"⟩, ⟨270, "DU/2011/654"⟩, ⟨274, "DU/2011/657"⟩, ⟨306, "DU/2011/696"⟩, ⟨307, "DU/2011/1038"⟩, ⟨310, "DU/2011/1039"⟩, ⟨314, "DU/2015/1994"⟩, ⟨323, "DU/2016/823"⟩, ⟨330, "DU/2017/599"⟩, ⟨335, "DU/2017/2217"⟩, ⟨338, "DU/2019/399"⟩, ⟨339, "DU/2020/1492"⟩, ⟨342, "DU/2020/374"⟩, ⟨353, "DU/2020/567"⟩, ⟨354, "DU/2020/695"⟩, ⟨355, "DU/2020/1262"⟩, ⟨357, "DU/2016/195"⟩, ⟨358, "DU/2020/1291"⟩, ⟨377, "DU/2006/1410"⟩, ⟨378, "DU/2006/1410"⟩, ⟨432, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨11, "DU/2001/1083"⟩, ⟨265, "DU/2010/679"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_1493
