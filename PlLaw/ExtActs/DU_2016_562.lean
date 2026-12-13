import PlLaw.Ext

/-! DU/2016/562: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_562
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/398" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/2001/1674" => .uchylony
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2004/1807" => .uchylony
  | "DU/2004/266" => .uchylony
  | "DU/2005/1249" => .obowiazujacy
  | "DU/2005/2146" => .uchylony
  | "DU/2008/1508" => .uchylony
  | "DU/2013/392" => .uchylony
  | "DU/2014/827" => .obowiazujacy
  | "DU/2015/1273" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2015/1850" => .uchylony
  | "DU/2015/2281" => .obowiazujacy
  | "DU/2015/489" => .uchylony
  | "DU/2015/577" => .uchylony
  | "DU/2015/584" => .uchylony
  | "DU/2016/68" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/1994/591"⟩, ⟨7, "DU/2015/1844"⟩, ⟨54, "DU/2015/892"⟩, ⟨54, "DU/2015/1844"⟩, ⟨54, "DU/2005/1249"⟩, ⟨212, "DU/2014/827"⟩, ⟨212, "DU/2015/1273"⟩, ⟨212, "DU/2015/1691"⟩, ⟨212, "DU/2015/1844"⟩, ⟨212, "DU/2015/2281"⟩, ⟨212, "DU/2003/1152"⟩, ⟨459, "DU/2015/1844"⟩, ⟨459, "DU/1994/398"⟩, ⟨584, "DU/2016/68"⟩, ⟨721, "DU/1997/934"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨48, "DU/2001/1674"⟩, ⟨48, "DU/2004/266"⟩, ⟨48, "DU/2005/2146"⟩, ⟨48, "DU/2008/1508"⟩, ⟨48, "DU/2015/1850"⟩, ⟨50, "DU/2015/584"⟩, ⟨50, "DU/2004/1807"⟩, ⟨54, "DU/2015/577"⟩, ⟨212, "DU/2013/392"⟩, ⟨459, "DU/2015/489"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_562
