import PlLaw.Ext

/-! DU/2018/697: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_697
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1950/336" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | "DU/2015/1991" => .obowiazujacy
  | "DU/2016/1618" => .uchylony
  | "DU/2017/1778" => .uchylony
  | "DU/2017/1844" => .uchylony
  | "DU/2017/1845" => .uchylony
  | "DU/2017/1938" => .uchylony
  | "DU/2017/2211" => .uchylony
  | "DU/2018/106" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/357" => .obowiazujacy
  | "DU/2018/398" => .obowiazujacy
  | "DU/2018/617" => .uchylony
  | "DU/2018/650" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1950/336"⟩, ⟨1, "DU/2018/650"⟩, ⟨1, "DU/1997/152"⟩, ⟨2, "DU/2018/106"⟩, ⟨2, "DU/2018/138"⟩, ⟨2, "DU/2018/357"⟩, ⟨2, "DU/2018/398"⟩, ⟨2, "DU/2018/650"⟩, ⟨2, "DU/1998/887"⟩, ⟨3, "DU/2018/650"⟩, ⟨3, "DU/2001/1381"⟩, ⟨36, "DU/2004/2135"⟩, ⟨37, "DU/2011/657"⟩, ⟨40, "DU/2018/650"⟩, ⟨40, "DU/2011/696"⟩, ⟨47, "DU/2015/1991"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/1618"⟩, ⟨1, "DU/2018/617"⟩, ⟨2, "DU/2017/1778"⟩, ⟨3, "DU/2017/2211"⟩, ⟨36, "DU/2017/1938"⟩, ⟨37, "DU/2017/1845"⟩, ⟨40, "DU/2017/1844"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_697
