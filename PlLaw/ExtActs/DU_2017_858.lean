import PlLaw.Ext

/-! DU/2017/858: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_858
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1983/207" => .obowiazujacy
  | "DU/2000/1118" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/1365" => .uchylony
  | "DU/2007/1280" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2014/1187" => .uchylony
  | "DU/2014/1392" => .uchylony
  | "DU/2015/1274" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/1793" => .uchylony
  | "DU/2016/1842" => .uchylony
  | "DU/2016/1933" => .obowiazujacy
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/1990" => .uchylony
  | "DU/2016/2066" => .obowiazujacy
  | "DU/2016/2169" => .obowiazujacy
  | "DU/2016/2260" => .obowiazujacy
  | "DU/2016/753" => .obowiazujacy
  | "DU/2017/132" => .obowiazujacy
  | "DU/2017/60" => .obowiazujacy
  | "DU/2017/777" => .obowiazujacy
  | "DU/2017/833" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2015/1274"⟩, ⟨0, "DU/2017/60"⟩, ⟨0, "DU/2000/1118"⟩, ⟨4, "DU/2015/1274"⟩, ⟨52, "DU/1983/207"⟩, ⟨53, "DU/2004/2135"⟩, ⟨56, "DU/2016/1933"⟩, ⟨56, "DU/2016/2169"⟩, ⟨56, "DU/2016/2260"⟩, ⟨56, "DU/2017/60"⟩, ⟨56, "DU/2017/777"⟩, ⟨59, "DU/2015/1274"⟩, ⟨59, "DU/2016/753"⟩, ⟨59, "DU/2016/2066"⟩, ⟨59, "DU/2017/60"⟩, ⟨59, "DU/2007/1280"⟩, ⟨62, "DU/2016/1948"⟩, ⟨62, "DU/2016/2066"⟩, ⟨62, "DU/2017/60"⟩, ⟨62, "DU/2013/1650"⟩, ⟨75, "DU/2015/1274"⟩, ⟨75, "DU/2016/1579"⟩, ⟨75, "DU/2017/132"⟩, ⟨75, "DU/2017/813"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2014/1392"⟩, ⟨52, "DU/2017/833"⟩, ⟨53, "DU/2016/1793"⟩, ⟨56, "DU/2016/1842"⟩, ⟨56, "DU/2005/1365"⟩, ⟨59, "DU/2014/1187"⟩, ⟨62, "DU/2016/1990"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_858
