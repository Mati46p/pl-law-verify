import PlLaw.Ext

/-! DU/2018/2429: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_2429
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | "DU/2017/1318" => .uchylony
  | "DU/2017/1524" => .obowiazujacy
  | "DU/2017/1844" => .uchylony
  | "DU/2017/1845" => .uchylony
  | "DU/2017/2211" => .uchylony
  | "DU/2017/2217" => .obowiazujacy
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/1036" => .uchylony
  | "DU/2018/1115" => .obowiazujacy
  | "DU/2018/123" => .uchylony
  | "DU/2018/1509" => .uchylony
  | "DU/2018/1510" => .uchylony
  | "DU/2018/1515" => .obowiazujacy
  | "DU/2018/1544" => .obowiazujacy
  | "DU/2018/2219" => .obowiazujacy
  | "DU/2018/650" => .obowiazujacy
  | "DU/2018/697" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/350"⟩, ⟨1, "DU/1992/86"⟩, ⟨4, "DU/2001/1381"⟩, ⟨11, "DU/2004/2135"⟩, ⟨45, "DU/2017/1524"⟩, ⟨45, "DU/2018/1115"⟩, ⟨45, "DU/2018/1515"⟩, ⟨45, "DU/2018/2219"⟩, ⟨45, "DU/2009/417"⟩, ⟨46, "DU/2018/697"⟩, ⟨46, "DU/2018/1515"⟩, ⟨46, "DU/2018/1544"⟩, ⟨46, "DU/2018/2219"⟩, ⟨46, "DU/2011/657"⟩, ⟨57, "DU/2018/650"⟩, ⟨57, "DU/2018/697"⟩, ⟨57, "DU/2018/1515"⟩, ⟨57, "DU/2018/1544"⟩, ⟨57, "DU/2011/696"⟩, ⟨60, "DU/2011/1039"⟩, ⟨61, "DU/2017/2217"⟩, ⟨61, "DU/2018/1000"⟩, ⟨61, "DU/2018/1544"⟩, ⟨62, "DU/2018/1515"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/1509"⟩, ⟨1, "DU/2018/1036"⟩, ⟨4, "DU/2017/2211"⟩, ⟨11, "DU/2018/1510"⟩, ⟨45, "DU/2017/1318"⟩, ⟨46, "DU/2017/1845"⟩, ⟨57, "DU/2017/1844"⟩, ⟨60, "DU/2018/123"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_2429
