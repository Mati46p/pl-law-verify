import PlLaw.Ext

/-! DU/2018/2219: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_2219
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2015/1994" => .obowiazujacy
  | "DU/2017/1318" => .uchylony
  | "DU/2017/1524" => .obowiazujacy
  | "DU/2017/1577" => .uchylony
  | "DU/2017/1845" => .uchylony
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/1115" => .obowiazujacy
  | "DU/2018/1515" => .obowiazujacy
  | "DU/2018/1544" => .obowiazujacy
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/2190" => .uchylony
  | "DU/2018/398" => .obowiazujacy
  | "DU/2018/505" => .uchylony
  | "DU/2018/650" => .obowiazujacy
  | "DU/2018/697" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2011/654"⟩, ⟨24, "DU/2018/398"⟩, ⟨24, "DU/2018/650"⟩, ⟨24, "DU/2018/1544"⟩, ⟨24, "DU/2000/1037"⟩, ⟨25, "DU/2017/1524"⟩, ⟨25, "DU/2018/1115"⟩, ⟨25, "DU/2018/1515"⟩, ⟨25, "DU/2009/417"⟩, ⟨32, "DU/2018/697"⟩, ⟨32, "DU/2018/1515"⟩, ⟨32, "DU/2018/1544"⟩, ⟨32, "DU/2011/657"⟩, ⟨33, "DU/2018/1000"⟩, ⟨33, "DU/2018/1669"⟩, ⟨33, "DU/2015/1994"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/2190"⟩, ⟨24, "DU/2017/1577"⟩, ⟨25, "DU/2017/1318"⟩, ⟨32, "DU/2017/1845"⟩, ⟨33, "DU/2018/505"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_2219
