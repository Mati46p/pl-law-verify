import PlLaw.Ext

/-! DU/2018/1481: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1481
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/602" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2011/1367" => .obowiazujacy
  | "DU/2017/1260" => .uchylony
  | "DU/2017/2200" => .uchylony
  | "DU/2018/1039" => .obowiazujacy
  | "DU/2018/1387" => .obowiazujacy
  | "DU/2018/1467" => .obowiazujacy
  | "DU/2018/169" => .uchylony
  | "DU/2018/475" => .uchylony
  | "DU/2018/650" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/1371"⟩, ⟨41, "DU/1997/602"⟩, ⟨61, "DU/2018/1039"⟩, ⟨61, "DU/2018/1387"⟩, ⟨61, "DU/2018/1467"⟩, ⟨61, "DU/2001/1148"⟩, ⟨62, "DU/2018/650"⟩, ⟨62, "DU/2011/1367"⟩, ⟨80, "DU/2016/1935"⟩, ⟨81, "DU/2016/1935"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/2200"⟩, ⟨41, "DU/2017/1260"⟩, ⟨61, "DU/2018/475"⟩, ⟨62, "DU/2018/169"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1481
