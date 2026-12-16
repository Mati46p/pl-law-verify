import PlLaw.Ext

/-! DU/2011/1133: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_1133
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1959/62" => .obowiazujacy
  | "DU/1960/168" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2003/1175" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2011/1133" => .obowiazujacy
  | "DU/2011/1573" => .uchylony
  | "DU/2012/589" => .obowiazujacy
  | "DU/2012/769" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2015/1607" => .obowiazujacy
  | "DU/2017/1257" => .uchylony
  | "DU/2017/1523" => .uchylony
  | "DU/2017/1938" => .uchylony
  | "DU/2017/60" => .obowiazujacy
  | "DU/2017/912" => .uchylony
  | "DU/2017/949" => .obowiazujacy
  | "DU/2018/149" => .obowiazujacy
  | "DU/2018/650" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2011/1133"⟩, ⟨0, "DU/2000/718"⟩, ⟨1, "DU/2015/1607"⟩, ⟨2, "DU/2017/60"⟩, ⟨2, "DU/2017/949"⟩, ⟨4, "DU/2011/1133"⟩, ⟨5, "DU/2015/1607"⟩, ⟨6, "DU/2017/60"⟩, ⟨6, "DU/2017/949"⟩, ⟨12, "DU/2018/149"⟩, ⟨12, "DU/2018/650"⟩, ⟨12, "DU/2012/589"⟩, ⟨12, "DU/2012/769"⟩, ⟨12, "DU/2013/628"⟩, ⟨12, "DU/1960/168"⟩, ⟨13, "DU/1960/168"⟩, ⟨69, "DU/1959/62"⟩, ⟨78, "DU/2004/2135"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1523"⟩, ⟨12, "DU/2017/1257"⟩, ⟨12, "DU/2011/1573"⟩, ⟨12, "DU/2003/1175"⟩, ⟨23, "DU/2003/1175"⟩, ⟨26, "DU/2003/1175"⟩, ⟨27, "DU/2003/1175"⟩, ⟨28, "DU/2003/1175"⟩, ⟨36, "DU/2003/1175"⟩, ⟨39, "DU/2003/1175"⟩, ⟨41, "DU/2003/1175"⟩, ⟨44, "DU/2003/1175"⟩, ⟨69, "DU/2017/912"⟩, ⟨78, "DU/2017/1938"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_1133
