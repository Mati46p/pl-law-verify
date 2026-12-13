import PlLaw.Ext

/-! DU/2018/957: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_957
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/602" => .obowiazujacy
  | "DU/2011/151" => .obowiazujacy
  | "DU/2013/1446" => .obowiazujacy
  | "DU/2014/1589" => .obowiazujacy
  | "DU/2014/486" => .obowiazujacy
  | "DU/2015/1273" => .obowiazujacy
  | "DU/2015/2183" => .obowiazujacy
  | "DU/2015/541" => .obowiazujacy
  | "DU/2016/2001" => .obowiazujacy
  | "DU/2017/1260" => .uchylony
  | "DU/2017/2418" => .obowiazujacy
  | "DU/2017/978" => .uchylony
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/650" => .obowiazujacy
  | "DU/2018/79" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/602"⟩, ⟨27, "DU/2017/2418"⟩, ⟨27, "DU/2018/138"⟩, ⟨27, "DU/2018/650"⟩, ⟨27, "DU/2018/728"⟩, ⟨27, "DU/2011/151"⟩, ⟨47, "DU/2013/1446"⟩, ⟨47, "DU/2014/486"⟩, ⟨47, "DU/2014/1589"⟩, ⟨47, "DU/2015/1273"⟩, ⟨47, "DU/2015/2183"⟩, ⟨47, "DU/2016/2001"⟩, ⟨48, "DU/2015/541"⟩, ⟨48, "DU/2015/2183"⟩, ⟨48, "DU/2016/2001"⟩, ⟨53, "DU/2015/1273"⟩, ⟨73, "DU/2018/79"⟩, ⟨73, "DU/2018/650"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1260"⟩, ⟨27, "DU/2017/978"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_957
